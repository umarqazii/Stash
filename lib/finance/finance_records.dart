import 'package:isar_community/isar.dart';

part 'finance_records.g.dart';

enum ExpenseBucket {
  donation('Donation'),
  saving('Saving'),
  invest('Invest'),
  debit('Debit'),
  family('Family'),
  personal('Personal'),
  others('Others');

  const ExpenseBucket(this.label);

  final String label;
}

@collection
class MonthlyIncome {
  // YYYYMM makes each month a unique record.
  late Id id;
  late int amount;
}

@collection
class BudgetExpense {
  Id id = Isar.autoIncrement;

  @Index()
  String? syncId;

  @Index()
  late int month;

  @Enumerated(EnumType.name)
  late ExpenseBucket bucket;

  late String description;
  late int amount;
}

@collection
class FinanceSyncAccount {
  Id id = 1;
  late String userId;
}

@collection
class FinanceChange {
  Id id = Isar.autoIncrement;
  late String mutationId;
  late String recordKey;
  late String payload;
}
