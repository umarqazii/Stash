import 'package:flutter/material.dart';

import '../utils/amount_format.dart';
import 'finance_records.dart';

class FinanceEntrySheet extends StatefulWidget {
  const FinanceEntrySheet({
    super.key,
    required this.title,
    required this.onSave,
    this.amount,
    this.bucket,
    this.description,
    this.onDelete,
  });

  final String title;
  final int? amount;
  final ExpenseBucket? bucket;
  final String? description;
  final Future<void> Function(int amount, ExpenseBucket? bucket, String name)
  onSave;
  final Future<void> Function()? onDelete;

  @override
  State<FinanceEntrySheet> createState() => _FinanceEntrySheetState();
}

class _FinanceEntrySheetState extends State<FinanceEntrySheet> {
  final _form = GlobalKey<FormState>();
  late final _amount = TextEditingController(
    text: widget.amount == null ? '' : formatAmount(widget.amount!.toDouble()),
  );
  late final _description = TextEditingController(text: widget.description);
  late ExpenseBucket? _bucket = widget.bucket;
  bool _busy = false;
  bool _confirmingDelete = false;
  String? _error;

  @override
  void dispose() {
    _amount.dispose();
    _description.dispose();
    super.dispose();
  }

  int? get _rupees => int.tryParse(_amount.text.replaceAll(',', ''));

  Future<void> _run(Future<void> Function() action, String errorMessage) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
      if (mounted) Navigator.pop(context, true);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = errorMessage;
      });
    }
  }

  void _save() {
    if (_busy || _form.currentState?.validate() != true) return;
    _run(
      () => widget.onSave(_rupees!, _bucket, _description.text.trim()),
      'Couldn’t save. Try again.',
    );
  }

  void _setDeleteConfirmation(bool show) {
    FocusScope.of(context).unfocus();
    setState(() {
      _confirmingDelete = show;
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isExpense = widget.description != null;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return PopScope(
      canPop: !_busy,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  _confirmingDelete ? 'Delete expense?' : widget.title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 16),
                if (_confirmingDelete)
                  Text('Remove “${widget.description}” from this month?')
                else
                  _entryForm(isExpense),
                if (_error case final error?) ...[
                  const SizedBox(height: 12),
                  Text(error, style: TextStyle(color: colors.error)),
                ],
                const SizedBox(height: 20),
                OverflowBar(
                  alignment: MainAxisAlignment.end,
                  spacing: 8,
                  overflowSpacing: 8,
                  children: [
                    if (!_confirmingDelete && widget.onDelete != null)
                      TextButton(
                        onPressed: _busy
                            ? null
                            : () => _setDeleteConfirmation(true),
                        style: TextButton.styleFrom(
                          foregroundColor: colors.error,
                        ),
                        child: const Text('Delete'),
                      ),
                    TextButton(
                      onPressed: _busy
                          ? null
                          : _confirmingDelete
                          ? () => _setDeleteConfirmation(false)
                          : () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    if (_confirmingDelete)
                      FilledButton(
                        onPressed: _busy
                            ? null
                            : () => _run(
                                widget.onDelete!,
                                'Couldn’t delete the expense. Try again.',
                              ),
                        style: FilledButton.styleFrom(
                          backgroundColor: colors.error,
                          foregroundColor: colors.onError,
                        ),
                        child: Text(_busy ? 'Deleting…' : 'Delete expense'),
                      )
                    else
                      FilledButton(
                        onPressed: _busy ? null : _save,
                        child: Text(_busy ? 'Saving…' : 'Save'),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _entryForm(bool isExpense) {
    return Form(
      key: _form,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isExpense) ...[
            DropdownButtonFormField<ExpenseBucket>(
              initialValue: _bucket,
              decoration: const InputDecoration(labelText: 'Bucket'),
              items: [
                for (final bucket in ExpenseBucket.values)
                  DropdownMenuItem(value: bucket, child: Text(bucket.label)),
              ],
              validator: (value) => value == null ? 'Choose a bucket.' : null,
              onChanged: _busy
                  ? null
                  : (value) => setState(() => _bucket = value),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _description,
              enabled: !_busy,
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(labelText: 'Description'),
              validator: (value) => value!.trim().isEmpty
                  ? 'Enter an expense description.'
                  : null,
            ),
            const SizedBox(height: 12),
          ],
          TextFormField(
            controller: _amount,
            enabled: !_busy,
            autofocus: !isExpense,
            keyboardType: TextInputType.number,
            inputFormatters: const [AmountInputFormatter()],
            decoration: const InputDecoration(labelText: 'Amount (Rs.)'),
            validator: (_) {
              final value = _rupees;
              if (value == null || value < (isExpense ? 1 : 0)) {
                return isExpense ? 'Enter a positive amount.' : 'Enter income.';
              }
              if (value > 999999999999) return 'Enter up to 12 digits.';
              return null;
            },
            onFieldSubmitted: (_) => _save(),
          ),
        ],
      ),
    );
  }
}
