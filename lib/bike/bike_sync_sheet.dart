import 'package:flutter/material.dart';

import '../finance/finance_cloud.dart';
import 'bike_store.dart';

class BikeSyncSheet extends StatefulWidget {
  const BikeSyncSheet({super.key});

  @override
  State<BikeSyncSheet> createState() => _BikeSyncSheetState();
}

class _BikeSyncSheetState extends State<BikeSyncSheet> {
  final _cloud = FinanceCloud.instance;
  late final _store = BikeStore.open();
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _cloud.start().then((_) => _cloud.requestSync());
  }

  Future<void> _run(Future<void> Function() action) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
    } catch (_) {
      if (mounted) {
        setState(() => _error = 'Couldn’t complete that action. Try again.');
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      child: ListenableBuilder(
        listenable: Listenable.merge([_cloud, _cloud.bikeStatus]),
        builder: (context, _) => FutureBuilder<String?>(
          future: _store.then((store) => store.owner()),
          builder: (context, snapshot) {
            final user = _cloud.user;
            final owner = snapshot.data;
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Bike sync',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 12),
                if (!FinanceCloud.isSupported)
                  const Text(
                    'Cloud configuration is missing. Run the Stash (with cloud sync) profile.',
                  )
                else ...[
                  if (user?.email case final email?) Text(email),
                  Text(_cloud.bikeStatus.value),
                  const SizedBox(height: 12),
                  if (user == null || (owner != null && owner != user.id))
                    FilledButton(
                      onPressed: _busy
                          ? null
                          : () => _run(_cloud.signInWithGoogle),
                      child: const Text('Continue with Google'),
                    )
                  else if (snapshot.connectionState == ConnectionState.done &&
                      !snapshot.hasError &&
                      owner == null) ...[
                    const Text(
                      'Link Bike to sync this device’s existing fillings and future changes.',
                    ),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: _busy
                          ? null
                          : () => _run(() async {
                              await (await _store).link(user.id);
                              _cloud.bikeStatus.value = 'Syncing Bike…';
                              _cloud.requestSync();
                            }),
                      child: const Text('Link Bike'),
                    ),
                  ] else if (owner != null)
                    OutlinedButton(
                      onPressed: _busy ? null : _cloud.requestSync,
                      child: const Text('Sync now'),
                    ),
                ],
                if (_error case final error?)
                  Text(
                    error,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    ),
  );
}
