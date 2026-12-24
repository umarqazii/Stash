import 'package:flutter/material.dart';
import 'dart:async';
import 'package:isar_community/isar.dart' show IsarError;

import '../../utils/amount_format.dart';
import '../finance_cloud.dart';
import 'projection_records.dart';
import 'projection_store.dart';

class ProjectionScreen extends StatefulWidget {
  const ProjectionScreen({super.key});

  @override
  State<ProjectionScreen> createState() => _ProjectionScreenState();
}

class _ProjectionScreenState extends State<ProjectionScreen> {
  final _cloud = FinanceCloud.instance;
  bool _showIncome = false;
  bool _recoveredLocally = false;
  Future<ProjectionStore>? _openingStore;
  Future<ProjectionStore> get _store =>
      _openingStore ??= ProjectionStore.open();
  late var _data = _read();
  StreamSubscription<void>? _updates;

  @override
  void initState() {
    super.initState();
    unawaited(_observe());
    _cloud.requestSync();
  }

  Future<void> _observe() async {
    try {
      final store = await _store;
      if (!mounted) return;
      await _updates?.cancel();
      if (mounted) _updates = store.watch().listen((_) => _refresh());
    } catch (_) {
      // The screen's data loader reports storage errors.
    }
  }

  @override
  void dispose() {
    unawaited(_updates?.cancel());
    super.dispose();
  }

  Future<(int?, List<ProjectionItem>)> _read() async {
    try {
      final store = await _store;
      final data = await store.read();
      _recoveredLocally = await store.recoveredLocally();
      return data;
    } catch (error, stack) {
      _openingStore = null;
      debugPrint('Projection local load failed: ${error.runtimeType}');
      debugPrintStack(stackTrace: stack);
      rethrow;
    }
  }

  void _retry() {
    _openingStore = null;
    _refresh();
    unawaited(_observe());
  }

  void _refresh() {
    if (!mounted) return;
    setState(() {
      _data = _read();
    });
  }

  Future<void> _commit(Future<void> Function(ProjectionStore) action) async {
    await action(await _store);
    _refresh();
    _cloud.requestSync();
  }

  Future<void> _toggle(ProjectionItem expense, bool done) =>
      _runAction(() => _commit((store) => store.toggle(expense.key, done)));

  Future<void> _runAction(Future<void> Function() action) async {
    try {
      await action();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Couldn’t complete that action. Try again.'),
          ),
        );
      }
    }
  }

  Future<void> _openEditor({
    int? income,
    ProjectionCategory? category,
    ProjectionItem? expense,
  }) async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      isDismissible: false,
      enableDrag: false,
      builder: (_) => _ProjectionEditor(
        amount: expense?.amount ?? income,
        description: expense?.description ?? '',
        category: expense?.category ?? category,
        onSave: (amount, description, category) => _commit(
          (store) => category == null
              ? store.saveIncome(amount)
              : store.saveExpense(
                  key: expense?.key,
                  category: category,
                  description: description,
                  amount: amount,
                ),
        ),
        onDelete: expense == null ? null : () => _delete(expense),
      ),
    );
    if (saved == true) _refresh();
  }

  Future<void> _delete(ProjectionItem expense) =>
      _commit((store) => store.delete(expense.key));

  Future<void> _confirmDelete(ProjectionItem expense) => _confirmAction(
    'Delete planned expense?',
    expense.description,
    'Delete',
    () => _delete(expense),
  );

  Future<void> _confirmAction(
    String title,
    String details,
    String button,
    Future<void> Function() action,
  ) async {
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(title),
              const SizedBox(height: 8),
              Text(details),
              const SizedBox(height: 16),
              OverflowBar(
                alignment: MainAxisAlignment.end,
                spacing: 8,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: const Text('Cancel'),
                  ),
                  FilledButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: Text(button),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    if (confirmed == true) await _runAction(action);
  }

  Future<void> _reset() => _confirmAction(
    'Reset Projection?',
    'Clear all checkmarks and remove non-default expenses. Income and edits to your default expenses stay.',
    'Reset',
    () => _commit((store) => store.reset()),
  );

  void _openSync() {
    if (!FinanceCloud.isSupported) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Projection sync needs the Supabase and Google settings from .env. '
            'Stop the app and run flutter run --dart-define-from-file=.env.',
          ),
        ),
      );
      return;
    }
    unawaited(_cloud.start());
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: ListenableBuilder(
            listenable: Listenable.merge([_cloud, _cloud.projectionStatus]),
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
                      'Projection sync',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    if (user?.email case final email?) Text(email),
                    Text(_cloud.projectionStatus.value),
                    const SizedBox(height: 12),
                    if (user == null || (owner != null && owner != user.id))
                      FilledButton(
                        onPressed: () => _runAction(_cloud.signInWithGoogle),
                        child: const Text('Continue with Google'),
                      )
                    else if (owner == null &&
                        snapshot.connectionState == ConnectionState.done &&
                        !snapshot.hasError)
                      FilledButton(
                        onPressed: () async {
                          await _runAction(() async {
                            await (await _store).link(user.id);
                            _cloud.projectionStatus.value =
                                'Syncing Projection…';
                            _cloud.requestSync();
                          });
                        },
                        child: const Text('Link Projection'),
                      )
                    else if (owner != null)
                      OutlinedButton(
                        onPressed: _cloud.requestSync,
                        child: const Text('Sync now'),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Projection'),
      actions: [
        TextButton(onPressed: _reset, child: const Text('Reset')),
        if (FinanceCloud.isAndroid)
          IconButton(
            tooltip: 'Projection sync',
            onPressed: _openSync,
            icon: const Icon(Icons.cloud_sync_outlined),
          ),
      ],
    ),
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: FutureBuilder<(int?, List<ProjectionItem>)>(
            future: _data,
            builder: (context, snapshot) {
              if (snapshot.hasError && !snapshot.hasData) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'Couldn’t read Projection from this device.',
                        ),
                        const SizedBox(height: 8),
                        Text(
                          snapshot.error is FormatException
                              ? (snapshot.error as FormatException).message
                              : snapshot.error is IsarError
                              ? (snapshot.error as IsarError).message
                              : 'Local read error: ${snapshot.error.runtimeType}.',
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        TextButton(
                          onPressed: _retry,
                          child: const Text('Retry loading projection'),
                        ),
                      ],
                    ),
                  ),
                );
              }
              final data = snapshot.data;
              if (data == null) {
                return const Center(child: CircularProgressIndicator());
              }
              return _content(data.$1, data.$2);
            },
          ),
        ),
      ),
    ),
  );

  Widget _content(int? income, List<ProjectionItem> expenses) {
    final projected = _total(expenses);
    final actual = _total(expenses.where((row) => row.done));
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        if (_recoveredLocally)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              'Recovered a readable local copy. You can keep editing offline. '
              'This copy may be older; sync will fetch the latest plan. '
              'The unreadable data and pending edits have been preserved.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        _overview(income, projected, actual),
        const SizedBox(height: 22),
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            'Expense categories',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        for (final category in ProjectionCategory.values)
          _categoryCard(
            category,
            income,
            expenses.where((row) => row.category == category).toList(),
          ),
      ],
    );
  }

  Widget _categoryCard(
    ProjectionCategory category,
    int? income,
    List<ProjectionItem> rows,
  ) {
    final projected = _total(rows);
    final actual = _total(rows.where((row) => row.done));
    final theme = Theme.of(context);
    final (icon, accent, tint) = switch (category) {
      ProjectionCategory.necessities => (
        Icons.home_outlined,
        const Color(0xFF315E50),
        const Color(0xFFE4F1E9),
      ),
      ProjectionCategory.savinvestments => (
        Icons.savings_outlined,
        const Color(0xFF65477B),
        const Color(0xFFF1E8F6),
      ),
      ProjectionCategory.discretionary => (
        Icons.shopping_bag_outlined,
        const Color(0xFF8A4B31),
        const Color(0xFFFFEDDF),
      ),
    };
    return Card.outlined(
      color: theme.colorScheme.surfaceContainerLowest,
      margin: const EdgeInsets.only(bottom: 10),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        key: PageStorageKey(category),
        shape: const Border(),
        collapsedShape: const Border(),
        tilePadding: const EdgeInsets.symmetric(horizontal: 12),
        leading: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: tint,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: accent, size: 20),
        ),
        title: Row(
          children: [
            Text(
              category.label,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            IconButton(
              tooltip: 'Add planned expense to ${category.label}',
              onPressed: () => _openEditor(category: category),
              color: accent,
              icon: const Icon(Icons.add_circle_outline, size: 21),
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Planned ${_categoryTotal(projected, income)}'),
              Text('Done ${_categoryTotal(actual, income)}'),
              if (projected > 0) ...[
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: (actual / projected).clamp(0.0, 1.0),
                  semanticsLabel: '${category.label} spending marked done',
                  minHeight: 4,
                  borderRadius: BorderRadius.circular(3),
                  color: accent,
                  backgroundColor: tint,
                ),
              ],
            ],
          ),
        ),
        children: [
          const Divider(height: 1),
          if (rows.isEmpty)
            const ListTile(dense: true, title: Text('No planned expenses')),
          for (final (index, row) in rows.indexed) ...[
            if (index > 0) const Divider(height: 1, indent: 58, endIndent: 12),
            ListTile(
              dense: true,
              contentPadding: const EdgeInsets.symmetric(horizontal: 8),
              leading: Checkbox(
                value: row.done,
                activeColor: accent,
                semanticLabel:
                    'Mark ${row.description} as ${row.done ? 'not done' : 'done'}',
                onChanged: (done) => _toggle(row, done!),
              ),
              title: Text(
                row.description,
                style: row.done
                    ? TextStyle(color: theme.colorScheme.onSurfaceVariant)
                    : null,
              ),
              subtitle: Text(_money(row.amount)),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    tooltip: 'Edit ${row.description}',
                    onPressed: () => _openEditor(expense: row),
                    icon: const Icon(Icons.edit_outlined),
                  ),
                  IconButton(
                    tooltip: 'Delete ${row.description}',
                    onPressed: () => _confirmDelete(row),
                    icon: const Icon(Icons.delete_outline),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _overview(int? income, int projected, int actual) {
    const ink = Color(0xFFFFF3EB);
    const muted = Color(0xFFF0CBC5);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
          colors: [Color(0xFF382331), Color(0xFF673749)],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: DefaultTextStyle(
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: ink),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'MONTHLY INCOME',
                        style: TextStyle(
                          color: muted,
                          fontSize: 11,
                          letterSpacing: 1.6,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            income == null
                                ? '—'
                                : _showIncome
                                ? _money(income)
                                : '••••••',
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          if (income != null)
                            IconButton(
                              tooltip: _showIncome
                                  ? 'Hide income'
                                  : 'Show income',
                              onPressed: () =>
                                  setState(() => _showIncome = !_showIncome),
                              color: ink,
                              icon: Icon(
                                _showIncome
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                                size: 20,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                  TextButton.icon(
                    style: TextButton.styleFrom(foregroundColor: ink),
                    onPressed: () => _openEditor(income: income),
                    icon: Icon(
                      income == null ? Icons.add : Icons.edit_outlined,
                      size: 16,
                    ),
                    label: Text(income == null ? 'Set income' : 'Edit income'),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _balancePanel(
                      'Projected',
                      projected,
                      income,
                      Icons.event_note_outlined,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _balancePanel(
                      'Actual',
                      actual,
                      income,
                      Icons.task_alt_outlined,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _balancePanel(String label, int spent, int? income, IconData icon) {
    final remaining = income == null ? null : income - spent;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0x1FFFFFFF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Icon(icon, size: 16, color: const Color(0xFFF0CBC5)),
              Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            remaining == null ? '—' : _money(remaining),
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: remaining != null && remaining < 0
                  ? const Color(0xFFFFAD98)
                  : null,
            ),
          ),
          const Text(
            'Remaining',
            style: TextStyle(color: Color(0xFFF0CBC5), fontSize: 12),
          ),
          const SizedBox(height: 8),
          Text('${_money(spent)} spent', style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  int _total(Iterable<ProjectionItem> rows) =>
      rows.fold(0, (sum, row) => sum + row.amount);
  String _money(int amount) => formatRupees(amount.toDouble());
  String _categoryTotal(int amount, int? income) =>
      income == null || income == 0
      ? _money(amount)
      : '${_money(amount)} · ${(amount / income * 100).toStringAsFixed(1)}%';
}

class _ProjectionEditor extends StatefulWidget {
  const _ProjectionEditor({
    required this.amount,
    required this.description,
    required this.category,
    required this.onSave,
    this.onDelete,
  });

  final int? amount;
  final String description;
  final ProjectionCategory? category;
  final Future<void> Function(int, String, ProjectionCategory?) onSave;
  final Future<void> Function()? onDelete;

  @override
  State<_ProjectionEditor> createState() => _ProjectionEditorState();
}

class _ProjectionEditorState extends State<_ProjectionEditor> {
  final _form = GlobalKey<FormState>();
  late final _description = TextEditingController(text: widget.description);
  late final _amount = TextEditingController(text: widget.amount?.toString());
  late var _category = widget.category;
  bool _busy = false;
  bool _confirmDelete = false;
  String? _error;

  @override
  void dispose() {
    _description.dispose();
    _amount.dispose();
    super.dispose();
  }

  int? get _value => int.tryParse(_amount.text.replaceAll(',', ''));

  Future<void> _submit(Future<void> Function() action) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
      if (mounted) Navigator.pop(context, true);
    } catch (_) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = 'Couldn’t save changes. Try again.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_busy,
    child: Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _form,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  _confirmDelete
                      ? 'Delete planned expense?'
                      : _category == null
                      ? 'Projection income'
                      : widget.onDelete == null
                      ? 'Add planned expense'
                      : 'Edit planned expense',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                if (!_confirmDelete) ...[
                  if (_category != null) ...[
                    DropdownButtonFormField<ProjectionCategory>(
                      initialValue: _category,
                      decoration: const InputDecoration(labelText: 'Category'),
                      items: [
                        for (final category in ProjectionCategory.values)
                          DropdownMenuItem(
                            value: category,
                            child: Text(category.label),
                          ),
                      ],
                      onChanged: _busy
                          ? null
                          : (value) => setState(() => _category = value),
                    ),
                    TextFormField(
                      controller: _description,
                      enabled: !_busy,
                      decoration: const InputDecoration(
                        labelText: 'Description',
                      ),
                      validator: (value) =>
                          value!.trim().isEmpty ? 'Enter a description.' : null,
                    ),
                  ],
                  TextFormField(
                    controller: _amount,
                    enabled: !_busy,
                    keyboardType: TextInputType.number,
                    inputFormatters: const [AmountInputFormatter()],
                    decoration: const InputDecoration(
                      labelText: 'Amount (Rs.)',
                    ),
                    validator: (_) {
                      final value = _value;
                      return value == null ||
                              value < (_category == null ? 0 : 1) ||
                              value > 999999999999
                          ? 'Enter a valid amount up to 12 digits.'
                          : null;
                    },
                  ),
                ],
                if (_error case final error?) Text(error),
                const SizedBox(height: 16),
                OverflowBar(
                  alignment: MainAxisAlignment.end,
                  spacing: 8,
                  children: [
                    if (widget.onDelete != null && !_confirmDelete)
                      TextButton(
                        onPressed: _busy
                            ? null
                            : () => setState(() => _confirmDelete = true),
                        child: const Text('Delete'),
                      ),
                    TextButton(
                      onPressed: _busy
                          ? null
                          : () {
                              if (_confirmDelete) {
                                setState(() => _confirmDelete = false);
                              } else {
                                Navigator.pop(context);
                              }
                            },
                      child: const Text('Cancel'),
                    ),
                    FilledButton(
                      onPressed: _busy
                          ? null
                          : () {
                              if (_confirmDelete) {
                                _submit(widget.onDelete!);
                              } else if (_form.currentState!.validate()) {
                                _submit(
                                  () => widget.onSave(
                                    _value!,
                                    _description.text.trim(),
                                    _category,
                                  ),
                                );
                              }
                            },
                      child: Text(_confirmDelete ? 'Delete expense' : 'Save'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
