import 'package:flutter/material.dart';

import 'finance_cloud.dart';

class FinanceSyncSheet extends StatefulWidget {
  const FinanceSyncSheet({super.key});

  @override
  State<FinanceSyncSheet> createState() => _FinanceSyncSheetState();
}

class _FinanceSyncSheetState extends State<FinanceSyncSheet> {
  final _cloud = FinanceCloud.instance;
  bool _busy = false;
  String? _error;

  Future<void> _run(Future<void> Function() action, String error) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
    } catch (_) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: _cloud,
      builder: (context, _) {
        final status = _cloud.status;
        final account = _cloud.user;
        final message = switch (status) {
          FinanceSyncStatus.starting => 'Checking cloud sync…',
          FinanceSyncStatus.local =>
            _cloud.isLinked
                ? 'Sign in to resume syncing this device’s Finance data.'
                : 'Your budget is on this device. Sign in to use it on other devices.',
          FinanceSyncStatus.readyToLink =>
            'Link this device to upload its existing Finance data and sync future changes.',
          FinanceSyncStatus.wrongAccount =>
            'This device is linked to a different Google account. Sign in with that account to sync.',
          FinanceSyncStatus.syncing => 'Syncing Finance…',
          FinanceSyncStatus.synced => 'Finance is up to date.',
          FinanceSyncStatus.waiting =>
            'Sync is waiting. You can keep editing your budget on this device.',
        };
        return SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Finance sync', style: theme.textTheme.headlineSmall),
                const SizedBox(height: 12),
                Text(message),
                if (account?.email case final email?) ...[
                  const SizedBox(height: 8),
                  Text(email, style: theme.textTheme.titleSmall),
                ],
                if (_error case final error?) ...[
                  const SizedBox(height: 8),
                  Text(error, style: TextStyle(color: theme.colorScheme.error)),
                ],
                const SizedBox(height: 16),
                if (status == FinanceSyncStatus.readyToLink)
                  FilledButton(
                    onPressed: _busy
                        ? null
                        : () => _run(
                            _cloud.linkCurrentAccount,
                            'Couldn’t link this device. Try again.',
                          ),
                    child: const Text('Link this device'),
                  ),
                if (status == FinanceSyncStatus.synced ||
                    status == FinanceSyncStatus.waiting)
                  OutlinedButton(
                    onPressed: _busy
                        ? null
                        : () => _run(() async {
                            await _cloud.start();
                            _cloud.requestSync();
                          }, 'Couldn’t start sync. Try again.'),
                    child: const Text('Sync now'),
                  ),
                if (status == FinanceSyncStatus.local ||
                    status == FinanceSyncStatus.wrongAccount ||
                    status == FinanceSyncStatus.readyToLink ||
                    (status == FinanceSyncStatus.waiting && _cloud.isAvailable))
                  TextButton(
                    onPressed: _busy
                        ? null
                        : () => _run(
                            _cloud.signInWithGoogle,
                            'Google sign-in didn’t finish. Try again.',
                          ),
                    child: Text(
                      account == null
                          ? 'Continue with Google'
                          : 'Choose Google account',
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
