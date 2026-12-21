import 'finance_records.dart';

class FinanceSyncRecord {
  FinanceSyncRecord.income(int month, int amount)
    : this(key: 'income:$month', month: month, amount: amount);

  FinanceSyncRecord.expense(BudgetExpense expense)
    : this(
        key: expense.syncId!,
        month: expense.month,
        amount: expense.amount,
        bucket: expense.bucket,
        description: expense.description,
      );

  FinanceSyncRecord.deleted(BudgetExpense expense)
    : this(key: expense.syncId!, month: expense.month);

  const FinanceSyncRecord({
    required this.key,
    required this.month,
    this.amount,
    this.bucket,
    this.description,
  });

  factory FinanceSyncRecord.fromMap(Map<String, dynamic> row) {
    final bucket = row['bucket'] as String?;
    return FinanceSyncRecord(
      key: row['record_key'] as String,
      month: row['month'] as int,
      amount: row['amount'] as int?,
      bucket: bucket == null ? null : ExpenseBucket.values.byName(bucket),
      description: row['description'] as String?,
    );
  }

  final String key;
  final int month;
  final int? amount;
  final ExpenseBucket? bucket;
  final String? description;

  bool get isIncome => key.startsWith('income:');

  Map<String, Object?> toMap() => {
    'record_key': key,
    'month': month,
    'amount': amount,
    'bucket': bucket?.name,
    'description': description,
  };
}
