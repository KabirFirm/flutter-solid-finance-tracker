import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/year_month.dart';
import 'package:personal_finance_management/features/budgets/domain/entities/budget_entity.dart';
import 'package:personal_finance_management/features/budgets/domain/repositories/budget_repository.dart';
import 'package:personal_finance_management/features/budgets/domain/usecases/watch_budget_progress.dart';
import 'package:personal_finance_management/features/categories/domain/entities/category_entity.dart';
import 'package:personal_finance_management/features/categories/domain/repositories/category_repository.dart';
import 'package:personal_finance_management/features/dashboard/domain/usecases/watch_monthly_report.dart';
import 'package:personal_finance_management/features/dashboard/domain/usecases/watch_monthly_trend.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_entity.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_filter.dart';
import 'package:personal_finance_management/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:personal_finance_management/features/transactions/domain/usecases/save_transaction.dart';
import 'package:personal_finance_management/features/transactions/domain/validation/transaction_rules.dart';
import 'package:personal_finance_management/features/transactions/domain/validation/transaction_validator.dart';

import '../helpers/fixed_clock.dart';
import '../helpers/test_data.dart';

// Read-only stand-ins built from plain lists. They implement only the
// reader interfaces, so if a consumer below ever needed to write, this file
// would stop compiling.

class _Transactions implements TransactionReader {
  _Transactions(this.items);
  final List<TransactionEntity> items;

  @override
  Stream<List<TransactionEntity>> watch(TransactionFilter filter) =>
      Stream.value(items.where(filter.matches).toList());

  @override
  Future<TransactionEntity?> getById(int id) async =>
      items.where((t) => t.id == id).firstOrNull;
}

class _Categories implements CategoryReader {
  _Categories(this.items);
  final List<CategoryEntity> items;

  @override
  Stream<List<CategoryEntity>> watchAll({bool includeArchived = false}) =>
      Stream.value([
        for (final c in items)
          if (includeArchived || !c.isArchived) c,
      ]);

  @override
  Future<CategoryEntity?> getById(int id) async =>
      items.where((c) => c.id == id).firstOrNull;
}

class _Budgets implements BudgetReader {
  _Budgets(this.items);
  final List<BudgetEntity> items;

  @override
  Stream<List<BudgetEntity>> watchForMonth(YearMonth month) =>
      Stream.value(items.where((b) => b.month == month).toList());
}

/// Records writes only. `SaveTransaction` gets reads and writes from two
/// separate objects, so each side can be tested alone.
class _RecordingWriter implements TransactionWriter {
  final saved = <TransactionEntity>[];

  @override
  Future<int> save(TransactionEntity transaction) async {
    saved.add(transaction);
    return saved.length;
  }

  @override
  Future<void> delete(int id) async {}
}

/// Interface Segregation: every consumer is tested against the narrow
/// interface it declares, with nothing it does not call.
void main() {
  final groceries = aCategory(id: 1, name: 'Groceries');
  final shop = aTransaction(id: 1, categoryId: 1, amountMinor: 4000);
  final transactions = _Transactions([shop]);
  final categories = _Categories([groceries]);
  final budgets = _Budgets([aBudget(categoryId: 1, limitMinor: 10000)]);

  test('reports need only reader interfaces', () async {
    final report = await WatchMonthlyReport(
      transactions,
      categories,
      budgets,
      const [],
    )(march2026).first;
    final trend = await WatchMonthlyTrend(transactions)(march2026).first;

    expect(report.totals.expense, const Money(4000));
    expect(trend.last.totals.expense, const Money(4000));
  });

  test('budget progress needs only reader interfaces', () async {
    final progress = await WatchBudgetProgress(
      budgets,
      categories,
      transactions,
    )(march2026).first;

    expect(progress.single.remaining, const Money(6000));
  });

  test('validation rules need only readers', () async {
    final rule = ActiveCategoryRule(
      _Categories([groceries.copyWith(isArchived: true)]),
      transactions,
    );

    expect(await rule.check(aTransaction(categoryId: 1)), isNotNull);
  });

  test('SaveTransaction writes through the writer and reads through the '
      'reader, which can be different objects', () async {
    final writer = _RecordingWriter();
    final clock = FixedClock(DateTime(2026, 3, 20));
    final save = SaveTransaction(
      transactions,
      writer,
      TransactionValidator([CategoryMatchesTypeRule(categories)]),
      clock,
    );

    await save(anInput(id: 1, title: 'Corrected', categoryId: 1));

    final written = writer.saved.single;
    expect(written.title, 'Corrected');
    // createdAt came from the reader side, updatedAt from the clock.
    expect(written.createdAt, shop.createdAt);
    expect(written.updatedAt, clock.value);
  });
}
