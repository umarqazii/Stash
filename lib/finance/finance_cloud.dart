import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb;
import 'package:flutter/widgets.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:isar_community/isar.dart' show IsarError;
import 'package:supabase_flutter/supabase_flutter.dart';

import '../bike/bike_store.dart';
import 'finance_store.dart';
import 'finance_sync_record.dart';
import 'projection/projection_store.dart';

enum FinanceSyncStatus {
  starting,
  local,
  readyToLink,
  wrongAccount,
  syncing,
  synced,
  waiting,
}

class FinanceCloud extends ChangeNotifier with WidgetsBindingObserver {
  FinanceCloud._();

  static final instance = FinanceCloud._();
  static bool get isAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  static bool get isSupported =>
      isAndroid &&
      _url.isNotEmpty &&
      _anonKey.isNotEmpty &&
      _googleWebClientId.isNotEmpty;

  static const _googleWebClientId = String.fromEnvironment(
    'GOOGLE_WEB_CLIENT_ID',
  );
  static const _url = String.fromEnvironment('SUPABASE_URL');
  // Supabase's legacy public client key. Finance access requires a user session.
  static const _anonKey = String.fromEnvironment('SUPABASE_PUBLIC_KEY');
  static const _requestTimeout = Duration(seconds: 15);
  static const _refreshInterval = Duration(seconds: 30);

  final budgetUpdates = ValueNotifier<int>(0);
  final projectionStatus = ValueNotifier<String>(
    'Projection stays on this device until linked.',
  );
  final bikeStatus = ValueNotifier<String>(
    'Link Bike to sync fillings across devices.',
  );
  SupabaseClient? _client;
  Future<void>? _initializing;
  Future<void>? _initializingGoogle;
  Timer? _timer;
  bool _observing = false;
  bool _running = false;
  bool _requested = false;
  String? _owner;
  FinanceSyncStatus _status = FinanceSyncStatus.starting;

  FinanceSyncStatus get status => _status;
  User? get user => _client?.auth.currentUser;
  bool get isLinked => _owner != null;
  bool get isAvailable => _client != null;

  Future<void> start() async {
    if (!isSupported || _client != null) return;
    try {
      await (_initializing ??= _initialize());
    } catch (_) {
      _initializing = null;
      _setStatus(FinanceSyncStatus.waiting);
    }
  }

  Future<void> _initialize() async {
    // Supabase restores the stored session locally. Finance reads and writes
    // independently, even if session restoration or refresh fails.
    final store = await FinanceStore.open();
    _owner = await store.linkedUserId();
    final supabase = await Supabase.initialize(
      url: _url,
      anonKey: _anonKey,
      authOptions: const FlutterAuthClientOptions(detectSessionInUri: false),
    );
    final client = supabase.client;
    _client = client;
    client.auth.onAuthStateChange.listen(
      (_) => requestSync(),
      onError: (Object _) {
        if (!_running) _setStatus(FinanceSyncStatus.waiting);
      },
    );
    if (!_observing) {
      WidgetsBinding.instance.addObserver(this);
      _observing = true;
    }
    _scheduleForegroundSync();
    requestSync();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _scheduleForegroundSync();
      requestSync();
    } else {
      _timer?.cancel();
      _timer = null;
    }
  }

  void _scheduleForegroundSync() {
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    if (lifecycle == null || lifecycle == AppLifecycleState.resumed) {
      _timer ??= Timer.periodic(_refreshInterval, (_) => requestSync());
    }
  }

  Future<void> signInWithGoogle() async {
    await start();
    final client = _client;
    if (client == null) throw StateError('Cloud service unavailable.');
    final google = GoogleSignIn.instance;
    await (_initializingGoogle ??= google.initialize(
      serverClientId: _googleWebClientId,
    ));
    // Clear the SDK's selected account so the picker offers a choice.
    await google.signOut();
    final account = await google.authenticate();
    final idToken = account.authentication.idToken;
    if (idToken == null) throw StateError('Google did not return an ID token.');

    const scopes = ['email', 'profile'];
    final authorization =
        await account.authorizationClient.authorizationForScopes(scopes) ??
        await account.authorizationClient.authorizeScopes(scopes);
    await client.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
      accessToken: authorization.accessToken,
    );
  }

  Future<void> linkCurrentAccount() async {
    final account = user;
    if (account == null) throw StateError('Sign in to link Finance.');
    final store = await FinanceStore.open();
    await store.linkAccount(account.id);
    _owner = account.id;
    requestSync();
  }

  void requestSync() {
    _requested = true;
    if (!_running && _client != null) unawaited(_sync());
  }

  Future<void> _sync() async {
    _running = true;
    try {
      while (_requested) {
        _requested = false;
        final client = _client!;
        final account = user;
        if (account != null) {
          unawaited(_syncProjection(client, account.id));
          unawaited(_syncBike(client, account.id));
        } else {
          projectionStatus.value = 'Sign in to sync Projection.';
          bikeStatus.value = 'Sign in to sync Bike.';
        }
        if (account == null) {
          _setStatus(FinanceSyncStatus.local);
        } else if (_owner == null) {
          _setStatus(FinanceSyncStatus.readyToLink);
        } else if (_owner != account.id) {
          _setStatus(FinanceSyncStatus.wrongAccount);
        } else {
          _setStatus(FinanceSyncStatus.syncing);
          try {
            final store = await FinanceStore.open();
            await _push(client, store, account.id);
            await _pull(client, store, account.id);
            _setStatus(FinanceSyncStatus.synced);
          } catch (_) {
            _setStatus(FinanceSyncStatus.waiting);
          }
        }
      }
    } finally {
      _running = false;
    }
  }

  bool _projectionRunning = false;
  bool _projectionRequested = false;

  Future<void> _syncProjection(SupabaseClient client, String userId) async {
    _projectionRequested = true;
    if (_projectionRunning) return;
    _projectionRunning = true;
    try {
      while (_projectionRequested && user?.id == userId) {
        _projectionRequested = false;
        try {
          final result = await ProjectionStore.syncLinked(client, userId);
          if (user?.id != userId) break;
          projectionStatus.value = switch (result) {
            true => 'Projection is up to date.',
            false => 'Sign in with the account linked to Projection.',
            null => 'Link Projection to sync it across devices.',
          };
        } catch (error, stack) {
          if (user?.id == userId) {
            debugPrint('Projection sync failed: ${error.runtimeType}');
            debugPrintStack(stackTrace: stack);
            projectionStatus.value = switch (error) {
              IsarError() =>
                'Local Projection storage could not be accessed: ${error.message}',
              FormatException() =>
                'Projection data could not be read. ${error.message} '
                    'The cloud response was not saved over your local plan.',
              PostgrestException() =>
                'Projection sync failed (database ${error.code ?? 'error'}). '
                    'Your local plan and pending edits are retained.',
              AuthException() =>
                'Projection sign-in needs attention. Reconnect your account to sync.',
              TimeoutException() =>
                'Projection sync timed out. Your local plan and pending edits are retained.',
              _ =>
                'Projection sync failed (${error.runtimeType}). '
                    'Your local plan and pending edits are retained.',
            };
          }
        }
      }
    } finally {
      _projectionRunning = false;
      final current = user?.id;
      if (_projectionRequested && current != null) {
        unawaited(_syncProjection(client, current));
      }
    }
  }

  bool _bikeRunning = false;
  bool _bikeRequested = false;

  Future<void> _syncBike(SupabaseClient client, String userId) async {
    _bikeRequested = true;
    if (_bikeRunning) return;
    _bikeRunning = true;
    try {
      while (_bikeRequested && user?.id == userId) {
        _bikeRequested = false;
        try {
          final result = await BikeStore.syncLinked(client, userId);
          if (user?.id != userId) break;
          bikeStatus.value = switch (result) {
            true => 'Bike is up to date.',
            false => 'Sign in with the account linked to Bike.',
            null => 'Link Bike to sync it across devices.',
          };
        } catch (_) {
          if (user?.id == userId) {
            bikeStatus.value =
                'Sync is waiting. Changes are saved on this device.';
          }
        }
      }
    } finally {
      _bikeRunning = false;
      final current = user?.id;
      if (_bikeRequested && current != null) {
        unawaited(_syncBike(client, current));
      }
    }
  }

  Future<void> _push(
    SupabaseClient client,
    FinanceStore store,
    String userId,
  ) async {
    while (true) {
      final pending = await store.pendingChanges(100);
      if (pending.isEmpty) return;
      _checkAccount(userId);
      await client
          .rpc<int>(
            'stash_apply_finance_changes',
            params: {
              'p_user_id': userId,
              'p_changes': [
                for (final change in pending)
                  {
                    ...jsonDecode(change.payload) as Map<String, dynamic>,
                    'mutation_id': change.mutationId,
                  },
              ],
            },
          )
          .timeout(_requestTimeout);
      await store.acknowledge(pending);
    }
  }

  Future<void> _pull(
    SupabaseClient client,
    FinanceStore store,
    String userId,
  ) async {
    const pageSize = 250;
    String? after;
    while (true) {
      _checkAccount(userId);
      var query = client
          .from('stash_finance_records')
          .select('record_key, month, amount, bucket, description')
          .eq('user_id', userId);
      if (after != null) query = query.gt('record_key', after);
      final page = await query
          .order('record_key', ascending: true)
          .limit(pageSize)
          .timeout(_requestTimeout);
      _checkAccount(userId);
      if (page.isEmpty) return;
      final records = page.map(FinanceSyncRecord.fromMap).toList();
      if (await store.mergeRemote(records)) {
        budgetUpdates.value++;
      }
      if (page.length < pageSize) return;
      after = records.last.key;
    }
  }

  void _checkAccount(String userId) {
    if (user?.id != userId) throw StateError('The sync account changed.');
  }

  void _setStatus(FinanceSyncStatus status) {
    _status = status;
    notifyListeners();
  }
}
