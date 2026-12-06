import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/features/dashboard/domain/entities/metric_value.dart';
import 'package:personal_finance_management/features/dashboard/domain/entities/report_data.dart';
import 'package:personal_finance_management/features/dashboard/domain/metrics/report_metric.dart';
import 'package:personal_finance_management/features/dashboard/domain/usecases/watch_monthly_report.dart';
import 'package:personal_finance_management/features/dashboard/domain/usecases/watch_monthly_trend.dart';

import '../../../fakes/in_memory_budget_repository.dart';
import '../../../fakes/in_memory_category_repository.dart';
import '../../../fakes/in_memory_transaction_repository.dart';
import '../../../helpers/test_data.dart';

/// A metric written only for this test: proves new metrics plug in without
/// touching `WatchMonthlyReport`.
class _TransactionCountMetric implements ReportMetric {
  @override
  String get label => 'Transactions';

  @override
  MetricValue evaluate(ReportData data) =>
      MetricValue.count(data.transactions.length);
}

void main() {
  late InMemoryTransactionRepository transactions;
  late InMemoryCategoryRepository categories;
  late InMemoryBudgetRepository budgets;
  late int groceries;
  late int rent;

  setUp(() async {
    transactions = InMemoryTransactionRepository();
    categories = InMemoryCategoryRepository();
    budgets = InMemoryBudgetRepository();
    groceries = await categories.save(aCategory(name: 'Groceries'));
    rent = await categories.save(aCategory(name: 'Rent'));
  });

  WatchMonthlyReport watchReport([List<ReportMetric> metrics = const []]) =>
      WatchMonthlyReport(transactions, categories, budgets, metrics);

  group('WatchMonthlyReport', () {
    test('totals the month and ranks spending by category', () async {
      await transactions.save(
        aTransaction(amountMinor: 2500, categoryId: groceries),
      );
      await transactions.save(
        aTransaction(amountMinor: 7500, categoryId: rent),
      );
      await transactions.save(
        aTransaction(
          amountMinor: 90000,
          type: TransactionType.income,
          categoryId: 99,
        ),
      );
      await transactions.save(
        aTransaction(amountMinor: 999, transactionDate: DateTime(2026, 4, 1)),
      );

      final report = await watchReport()(march2026).first;

      expect(report.totals.expense, const Money(10000));
      expect(report.totals.income, const Money(90000));
      expect(report.expensesByCategory.map((e) => (e.category.name, e.share)), [
        ('Rent', 0.75),
        ('Groceries', 0.25),
      ]);
    });

    test('evaluates each registered metric, in order', () async {
      await transactions.save(aTransaction(categoryId: groceries));

      final report = await watchReport([_TransactionCountMetric()])(march2026)
          .first;

      expect(report.metrics, [
        const MetricResult(label: 'Transactions', value: MetricValue.count(1)),
      ]);
    });

    test('keeps labelling spending after its category is archived', () async {
      await transactions.save(aTransaction(categoryId: rent));
      await categories.archive(rent);

      final report = await watchReport()(march2026).first;

      expect(report.expensesByCategory.single.category.name, 'Rent');
    });

    test('lists the latest transactions with their categories', () async {
      for (var day = 1; day <= 7; day++) {
        await transactions.save(
          aTransaction(
            title: 'Day $day',
            categoryId: groceries,
            transactionDate: DateTime(2026, 3, day),
          ),
        );
      }
      await transactions.save(
        aTransaction(title: 'April', transactionDate: DateTime(2026, 4, 1)),
      );

      final report = await watchReport()(march2026).first;

      expect(report.recent.map((r) => r.transaction.title), [
        'Day 7',
        'Day 6',
        'Day 5',
        'Day 4',
        'Day 3',
      ]);
      expect(report.recent.first.category?.id, groceries);
    });

    test('updates when a transaction is added', () async {
      final expectation = expectLater(
        watchReport()(march2026).map((r) => r.totals.expense.minorUnits),
        emitsInOrder([0, 1500]),
      );
      await pumpEventQueue();
      await transactions.save(
        aTransaction(amountMinor: 1500, categoryId: groceries),
      );

      await expectation;
    });
  });

  group('WatchMonthlyTrend', () {
    test('one point per month, oldest first, including empty months', () async {
      await transactions.save(
        aTransaction(amountMinor: 100, transactionDate: DateTime(2026, 1, 20)),
      );
      await transactions.save(
        aTransaction(amountMinor: 300, transactionDate: DateTime(2026, 3, 2)),
      );
      await transactions.save(
        aTransaction(amountMinor: 999, transactionDate: DateTime(2025, 12, 31)),
      );

      final trend = await WatchMonthlyTrend(transactions)(
        march2026,
        months: 3,
      ).first;

      expect(trend.map((p) => (p.month.month, p.totals.expense.minorUnits)), [
        (1, 100),
        (2, 0),
        (3, 300),
      ]);
    });
  });
}
