import 'dart:convert';

import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import 'finance_records.dart';
import 'finance_sync_record.dart';

class MonthlyBudget {
  const MonthlyBudget(this.income, this.expenses);

  final int? income;
  final List<BudgetExpense> expenses;

  int get spent => expenses.fold(0, (total, expense) => total + expense.amount);
  int? get remaining => income == null ? null : income! - spent;
}

class FinanceStore {
  FinanceStore(this._isar);

  final Isar _isar;
  static const databaseName = 'stash_finance';
  static const schemas = [
    MonthlyIncomeSchema,
    BudgetExpenseSchema,
    FinanceSyncAccountSchema,
    FinanceChangeSchema,
  ];
  static const _uuid = Uuid();
  static Future<FinanceStore>? _opening;

  static Future<FinanceStore> open() => _opening ??= _open();

  static Future<FinanceStore> _open() async {
    try {
      final directory = await getApplicationSupportDirectory();
      final isar = await Isar.open(
        schemas,
        name: databaseName,
        directory: directory.path,
        inspector: false,
      );
      return FinanceStore(isar);
    } catch (_) {
      _opening = null;
      rethrow;
    }
  }

  static int monthKey(DateTime month) => month.year * 100 + month.month;

  Future<MonthlyBudget> readMonth(DateTime month) {
    final key = monthKey(month);
    return _isar.txn(() async {
      final income = await _isar.monthlyIncomes.get(key);
      final expenses = await _isar.budgetExpenses
          .where(sort: Sort.desc)
          .monthEqualTo(key)
          .findAll();
      return MonthlyBudget(income?.amount, expenses);
    });
  }

  Future<void> saveIncome(DateTime month, int amount) async {
    final income = MonthlyIncome()
      ..id = monthKey(month)
      ..amount = amount;
    await _isar.writeTxn(() async {
      await _isar.monthlyIncomes.put(income);
      if (await linkedUserId() != null) {
        await _queue(FinanceSyncRecord.income(income.id, amount));
      }
    });
  }

  Future<void> saveExpense(BudgetExpense expense) async {
    await _isar.writeTxn(() async {
      final existing = await _isar.budgetExpenses.get(expense.id);
      expense.syncId = existing?.syncId ?? expense.syncId ?? _uuid.v4();
      await _isar.budgetExpenses.put(expense);
      if (await linkedUserId() != null) {
        await _queue(FinanceSyncRecord.expense(expense));
      }
    });
  }

  Future<void> deleteExpense(Id id) async {
    await _isar.writeTxn(() async {
      final expense = await _isar.budgetExpenses.get(id);
      if (expense == null) return;
      await _isar.budgetExpenses.delete(id);
      if (expense.syncId != null && await linkedUserId() != null) {
        await _queue(FinanceSyncRecord.deleted(expense));
      }
    });
  }

  Future<String?> linkedUserId() async {
    return (await _isar.financeSyncAccounts.get(1))?.userId;
  }

  Future<void> linkAccount(String userId) {
    return _isar.writeTxn(() async {
      final existing = await linkedUserId();
      if (existing == userId) return;
      if (existing != null) throw StateError('Finance already has an owner.');

      await _isar.financeSyncAccounts.put(
        FinanceSyncAccount()..userId = userId,
      );
      for (final income in await _isar.monthlyIncomes.where().findAll()) {
        await _queue(FinanceSyncRecord.income(income.id, income.amount));
      }
      for (final expense in await _isar.budgetExpenses.where().findAll()) {
        expense.syncId ??= _uuid.v4();
        await _isar.budgetExpenses.put(expense);
        await _queue(FinanceSyncRecord.expense(expense));
      }
    });
  }

  Future<void> _queue(FinanceSyncRecord record) async {
    await _isar.financeChanges.put(
      FinanceChange()
        ..recordKey = record.key
        ..mutationId = _uuid.v4()
        ..payload = jsonEncode(record.toMap()),
    );
  }

  Future<List<FinanceChange>> pendingChanges(int limit) {
    return _isar.financeChanges.where().limit(limit).findAll();
  }

  Future<void> acknowledge(List<FinanceChange> changes) async {
    await _isar.writeTxn(
      () => _isar.financeChanges.deleteAll(
        changes.map((change) => change.id).toList(),
      ),
    );
  }

  Future<bool> mergeRemote(List<FinanceSyncRecord> records) {
    return _isar.writeTxn(() async {
      final pending =
          (await _isar.financeChanges.where().recordKeyProperty().findAll())
              .toSet();
      var changed = false;
      for (final record in records) {
        if (pending.contains(record.key)) continue;
        final amount = record.amount;
        if (record.isIncome) {
          final local = await _isar.monthlyIncomes.get(record.month);
          if (local?.amount != amount) {
            await _isar.monthlyIncomes.put(
              MonthlyIncome()
                ..id = record.month
                ..amount = amount!,
            );
            changed = true;
          }
          continue;
        }

        final local = await _isar.budgetExpenses
            .where()
            .syncIdEqualTo(record.key)
            .findFirst();
        if (amount == null) {
          if (local != null) {
            await _isar.budgetExpenses.delete(local.id);
            changed = true;
          }
        } else if (local?.amount != amount ||
            local?.description != record.description ||
            local?.bucket != record.bucket ||
            local?.month != record.month) {
          await _isar.budgetExpenses.put(
            (local ?? BudgetExpense())
              ..syncId = record.key
              ..month = record.month
              ..amount = amount
              ..description = record.description!
              ..bucket = record.bucket!,
          );
          changed = true;
        }
      }
      return changed;
    });
  }
}
