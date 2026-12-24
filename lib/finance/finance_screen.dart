import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/amount_format.dart';
import '../widgets/summary_card.dart';
import 'finance_cloud.dart';
import 'finance_entry_sheet.dart';
import 'finance_records.dart';
import 'finance_store.dart';
import 'finance_sync_sheet.dart';
import 'projection/projection_screen.dart';

class FinanceScreen extends StatefulWidget {
  const FinanceScreen({super.key});

  @override
  State<FinanceScreen> createState() => _FinanceScreenState();
}

class _FinanceScreenState extends State<FinanceScreen> {
  static const _bucketOrderKey = 'finance_bucket_order';

  final _cloud = FinanceCloud.instance;
  DateTime _month = DateTime.now();
  bool _showIncome = false;
  List<ExpenseBucket> _bucketOrder = ExpenseBucket.values;
  late final Future<void> _initialBucketOrder = _loadBucketOrder();
  late Future<MonthlyBudget> _budget = _readBudget();

  @override
  void initState() {
    super.initState();
    _cloud.budgetUpdates.addListener(_refresh);
  }

  @override
  void dispose() {
    _cloud.budgetUpdates.removeListener(_refresh);
    super.dispose();
  }

  Future<MonthlyBudget> _readBudget() async {
    final month = _month;
    await _initialBucketOrder;
    final store = await FinanceStore.open();
    return store.readMonth(month);
  }

  Future<void> _loadBucketOrder() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      final saved = preferences.getStringList(_bucketOrderKey) ?? const [];
      final remaining = {
        for (final bucket in ExpenseBucket.values) bucket.name: bucket,
      };
      _bucketOrder = [
        for (final name in saved) ?remaining.remove(name),
        ...remaining.values,
      ];
    } catch (_) {
      // The default order keeps Finance usable if preferences are unavailable.
    }
  }

  Future<void> _reorderBuckets(int oldIndex, int newIndex) async {
    if (newIndex > oldIndex) newIndex -= 1;
    if (newIndex == oldIndex) return;

    final order = [..._bucketOrder];
    final moved = order.removeAt(oldIndex);
    order.insert(newIndex, moved);
    setState(() => _bucketOrder = order);

    try {
      final preferences = await SharedPreferences.getInstance();
      final saved = await preferences.setStringList(
        _bucketOrderKey,
        order.map((bucket) => bucket.name).toList(),
      );
      if (!saved) throw StateError('Could not save the bucket order.');
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Couldn’t save the bucket order.')),
        );
      }
    }
  }

  void _refresh() {
    setState(() {
      _budget = _readBudget();
    });
  }

  void _changeMonth(int delta) {
    setState(() {
      _month = DateTime(_month.year, _month.month + delta);
      _budget = _readBudget();
    });
  }

  Future<void> _openEntrySheet(FinanceEntrySheet sheet) async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      isDismissible: false,
      enableDrag: false,
      builder: (_) => sheet,
    );
    if (saved == true) {
      if (mounted) _refresh();
      _cloud.requestSync();
    }
  }

  Future<void> _editIncome(int? income) {
    final month = _month;
    return _openEntrySheet(
      FinanceEntrySheet(
        title: 'Monthly income',
        amount: income,
        onSave: (amount, _, _) async {
          final store = await FinanceStore.open();
          await store.saveIncome(month, amount);
        },
      ),
    );
  }

  Future<void> _editExpense({ExpenseBucket? bucket, BudgetExpense? expense}) {
    final month = FinanceStore.monthKey(_month);
    return _openEntrySheet(
      FinanceEntrySheet(
        title: expense == null ? 'Add expense' : 'Edit expense',
        amount: expense?.amount,
        description: expense?.description ?? '',
        bucket: bucket,
        onSave: (amount, chosenBucket, description) async {
          final store = await FinanceStore.open();
          final entry = BudgetExpense()
            ..month = month
            ..bucket = chosenBucket!
            ..description = description
            ..amount = amount;
          if (expense != null) {
            entry.id = expense.id;
            entry.syncId = expense.syncId;
          }
          await store.saveExpense(entry);
        },
        onDelete: expense == null
            ? null
            : () async {
                final store = await FinanceStore.open();
                await store.deleteExpense(expense.id);
              },
      ),
    );
  }

  void _openSync() {
    unawaited(_cloud.start());
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => const FinanceSyncSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final monthLabel = MaterialLocalizations.of(
      context,
    ).formatMonthYear(_month);
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Finance'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const ProjectionScreen()),
            ),
            child: const Text('Projection'),
          ),
          if (FinanceCloud.isSupported)
            IconButton(
              tooltip: 'Finance sync',
              onPressed: _openSync,
              icon: const Icon(Icons.cloud_sync_outlined),
            ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
                  child: Row(
                    children: [
                      IconButton(
                        tooltip: 'Previous month',
                        onPressed: () => _changeMonth(-1),
                        icon: const Icon(Icons.chevron_left),
                      ),
                      Expanded(
                        child: Semantics(
                          liveRegion: true,
                          child: Text(
                            monthLabel,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleLarge,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Next month',
                        onPressed: () => _changeMonth(1),
                        icon: const Icon(Icons.chevron_right),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: FutureBuilder<MonthlyBudget>(
                    key: ValueKey(FinanceStore.monthKey(_month)),
                    future: _budget,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState != ConnectionState.done &&
                          !snapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (snapshot.hasError) {
                        return Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text('Couldn’t load this month.'),
                              TextButton(
                                onPressed: _refresh,
                                child: const Text('Try again'),
                              ),
                            ],
                          ),
                        );
                      }
                      return _monthContent(snapshot.requireData);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _monthContent(MonthlyBudget budget) {
    final theme = Theme.of(context);
    return CustomScrollView(
      key: PageStorageKey(FinanceStore.monthKey(_month)),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _monthSummary(budget),
                const SizedBox(height: 20),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    Text('Expense buckets', style: theme.textTheme.titleMedium),
                    FilledButton.icon(
                      onPressed: _editExpense,
                      icon: const Icon(Icons.add),
                      label: const Text('Add expense'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          sliver: SliverReorderableList(
            itemCount: _bucketOrder.length,
            onReorder: _reorderBuckets,
            itemBuilder: (context, index) =>
                _bucketCard(_bucketOrder[index], budget.expenses, index),
          ),
        ),
      ],
    );
  }

  Widget _monthSummary(MonthlyBudget budget) {
    final income = budget.income;
    final remaining = budget.remaining;
    final spent = budget.spent;
    final shareSpent = income != null && income > 0 ? spent / income : null;
    return SummaryCard(
      title: 'REMAINING THIS MONTH',
      amount: remaining == null ? '—' : formatRupees(remaining.toDouble()),
      detail: income == null
          ? 'Income not set'
          : _showIncome
          ? '${formatRupees(income.toDouble())} income'
          : '•••••• income',
      warn: remaining != null && remaining < 0,
      progress: shareSpent?.clamp(0.0, 1.0),
      progressLabel: 'Monthly income spent',
      footerLabel: '${formatRupees(spent.toDouble())} spent',
      footerDetail: shareSpent == null
          ? null
          : '${(shareSpent * 100).round()}% of income',
      action: income == null
          ? TextButton(
              onPressed: () => _editIncome(null),
              style: TextButton.styleFrom(
                foregroundColor: SummaryCard.foreground,
              ),
              child: const Text('Set income'),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: _showIncome ? 'Hide income' : 'Show income',
                  onPressed: () => setState(() => _showIncome = !_showIncome),
                  color: SummaryCard.foreground,
                  icon: Icon(
                    _showIncome
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    size: 18,
                  ),
                ),
                IconButton(
                  tooltip: 'Edit income',
                  onPressed: () => _editIncome(income),
                  color: SummaryCard.foreground,
                  icon: const Icon(Icons.edit_outlined, size: 18),
                ),
              ],
            ),
    );
  }

  Widget _bucketCard(
    ExpenseBucket bucket,
    List<BudgetExpense> expenses,
    int index,
  ) {
    final theme = Theme.of(context);
    final entries = expenses
        .where((expense) => expense.bucket == bucket)
        .toList();
    final total = entries.fold(0, (sum, expense) => sum + expense.amount);
    final totalLabel = formatRupees(total.toDouble());
    final count = entries.length;
    final expenseCount = count == 1 ? '1 expense' : '$count expenses';
    return Card(
      key: PageStorageKey(bucket),
      margin: const EdgeInsets.only(top: 8),
      color: theme.colorScheme.surfaceContainerLowest,
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        title: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Flexible(child: Text(bucket.label)),
                  IconButton(
                    tooltip: 'Add expense to ${bucket.label}',
                    onPressed: () => _editExpense(bucket: bucket),
                    color: theme.colorScheme.primary,
                    icon: const Icon(Icons.add, size: 20),
                  ),
                ],
              ),
            ),
            ReorderableDragStartListener(
              index: index,
              child: Tooltip(
                message: 'Drag to reorder ${bucket.label}',
                child: SizedBox(
                  width: 40,
                  height: 48,
                  child: Icon(
                    Icons.drag_indicator,
                    color: theme.colorScheme.outline,
                  ),
                ),
              ),
            ),
          ],
        ),
        subtitle: Text(count == 0 ? totalLabel : '$totalLabel · $expenseCount'),
        expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
        shape: const Border(),
        collapsedShape: const Border(),
        childrenPadding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          // const Divider(height: 1, thickness: 1),
          if (entries.isEmpty)
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 0, 12),
              child: Text(
                'No expenses yet',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          for (final (rowIndex, expense) in entries.indexed)
            Stack(
              children: [
                PositionedDirectional(
                  start: 0,
                  top: 0,
                  bottom: 0,
                  width: 16,
                  child: IgnorePointer(
                    child: CustomPaint(
                      painter: _ExpenseBranch(
                        color: theme.colorScheme.outlineVariant,
                        isLast: rowIndex == count - 1,
                        direction: Directionality.of(context),
                      ),
                    ),
                  ),
                ),
                ListTile(
                  dense: true,
                  contentPadding: const EdgeInsetsDirectional.only(start: 25),
                  titleTextStyle: theme.textTheme.bodyMedium,
                  subtitleTextStyle: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  title: Text(expense.description),
                  subtitle: Text(formatRupees(expense.amount.toDouble())),
                  trailing: const Icon(Icons.edit_outlined, size: 16),
                  onTap: () => _editExpense(bucket: bucket, expense: expense),
                ),
              ],
            ),
          if (entries.isNotEmpty) const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _ExpenseBranch extends CustomPainter {
  const _ExpenseBranch({
    required this.color,
    required this.isLast,
    required this.direction,
  });

  final Color color;
  final bool isLast;
  final TextDirection direction;

  @override
  void paint(Canvas canvas, Size size) {
    final rtl = direction == TextDirection.rtl;
    final trunk = rtl ? size.width - 5 : 5.0;
    final branchEnd = rtl ? 2.0 : size.width - 2;
    final middle = size.height / 2;
    final line = Paint()
      ..color = color
      ..strokeWidth = 1;
    canvas.drawLine(
      Offset(trunk, 0),
      Offset(trunk, isLast ? middle : size.height),
      line,
    );
    canvas.drawLine(Offset(trunk, middle), Offset(branchEnd, middle), line);
  }

  @override
  bool shouldRepaint(_ExpenseBranch oldDelegate) =>
      color != oldDelegate.color ||
      isLast != oldDelegate.isLast ||
      direction != oldDelegate.direction;
}
