import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/core/domain/year_month.dart';
import 'package:personal_finance_management/features/dashboard/domain/usecases/watch_monthly_report.dart';
import 'package:personal_finance_management/features/dashboard/domain/usecases/watch_monthly_trend.dart';

import '../../../fakes/in_memory_category_repository.dart';
import '../../../fakes/in_memory_transaction_repository.dart';
import '../../../helpers/test_data.dart';

void main() {
  const march = YearMonth(year: 2026, month: 3);
  late InMemoryTransactionRepository transactions;
  late InMemoryCategoryRepository categories;
  late int groceries;
  late int rent;

  setUp(() async {
    transactions = InMemoryTransactionRepository();
    categories = InMemoryCategoryRepository();
    groceries = await categories.save(aCategory(name: 'Groceries'));
    rent = await categories.save(aCategory(name: 'Rent'));
  });

  group('WatchMonthlyReport', () {
    test('ranks spending by amount with each share of the total', () async {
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
        aTransaction(amountMinor: 999, date: DateTime(2026, 4, 1)),
      );

      final report = await WatchMonthlyReport(transactions, categories)(march)
          .first;

      expect(report.totals.expense, const Money(10000));
      expect(report.totals.income, const Money(90000));
      expect(report.spending.map((s) => (s.category.name, s.share)), [
        ('Rent', 0.75),
        ('Groceries', 0.25),
      ]);
    });

    test('keeps labelling spending after its category is archived', () async {
      await transactions.save(aTransaction(categoryId: rent));
      await categories.archive(rent);

      final report = await WatchMonthlyReport(transactions, categories)(march)
          .first;

      expect(report.spending.single.category.name, 'Rent');
    });

    test('updates when a transaction is added', () async {
      final reports = WatchMonthlyReport(transactions, categories)(march);
      final expectation = expectLater(
        reports.map((r) => r.totals.expense.minorUnits),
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
    test(
      'returns one point per month, oldest first, including empty months',
      () async {
        await transactions.save(
          aTransaction(amountMinor: 100, date: DateTime(2026, 1, 20)),
        );
        await transactions.save(
          aTransaction(amountMinor: 300, date: DateTime(2026, 3, 2)),
        );
        await transactions.save(
          aTransaction(amountMinor: 999, date: DateTime(2025, 12, 31)),
        );

        final trend = await WatchMonthlyTrend(transactions)(
          march,
          months: 3,
        ).first;

        expect(trend.map((p) => (p.month.month, p.totals.expense.minorUnits)), [
          (1, 100),
          (2, 0),
          (3, 300),
        ]);
      },
    );
  });
}
