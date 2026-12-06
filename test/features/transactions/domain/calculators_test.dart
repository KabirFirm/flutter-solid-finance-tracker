import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/core/domain/year_month.dart';
import 'package:personal_finance_management/features/transactions/domain/calculators/category_expense_calculator.dart';
import 'package:personal_finance_management/features/transactions/domain/calculators/income_expense_calculator.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_totals.dart';

import '../../../helpers/test_data.dart';

void main() {
  final transactions = [
    aTransaction(
      amountMinor: 500000,
      type: TransactionType.income,
      categoryId: 9,
    ),
    aTransaction(amountMinor: 1200, categoryId: 1),
    aTransaction(amountMinor: 800, categoryId: 1),
    aTransaction(
      amountMinor: 3000,
      categoryId: 2,
      transactionDate: DateTime(2026, 2, 3),
    ),
  ];

  group('IncomeExpenseCalculator', () {
    const calculator = IncomeExpenseCalculator();

    test('adds income and expenses separately, in minor units', () {
      final totals = calculator.totals(transactions);

      expect(
        totals,
        const TransactionTotals(income: Money(500000), expense: Money(5000)),
      );
      expect(totals.balance, const Money(495000));
    });

    test('totals of nothing are empty', () {
      expect(calculator.totals(const []), TransactionTotals.empty);
      expect(TransactionTotals.empty.isEmpty, isTrue);
    });

    test('sums exactly where doubles would drift', () {
      final tenCents = List.generate(10, (_) => aTransaction(amountMinor: 10));

      expect(calculator.totals(tenCents).expense, const Money(100));
    });

    test('monthlyTotals fills months without transactions', () {
      const january = YearMonth(year: 2026, month: 1);
      const february = YearMonth(year: 2026, month: 2);

      final result = calculator.monthlyTotals(transactions, [
        january,
        february,
        march2026,
      ]);

      expect(result.keys, [january, february, march2026]);
      expect(result[january], TransactionTotals.empty);
      expect(result[february]!.expense, const Money(3000));
      expect(result[march2026]!.income, const Money(500000));
      expect(result[march2026]!.expense, const Money(2000));
    });
  });

  group('CategoryExpenseCalculator', () {
    const calculator = CategoryExpenseCalculator();

    test('totalsByCategory ignores income', () {
      expect(calculator.totalsByCategory(transactions), {
        1: const Money(2000),
        2: const Money(3000),
      });
    });

    test('breakdown ranks categories by amount with their share', () {
      final breakdown = calculator.breakdown(transactions, {
        1: aCategory(id: 1, name: 'Dining'),
        2: aCategory(id: 2, name: 'Rent'),
      });

      expect(breakdown.map((e) => (e.category.name, e.amount, e.share)), [
        ('Rent', const Money(3000), 0.6),
        ('Dining', const Money(2000), 0.4),
      ]);
    });

    test('unknown categories are left out but still count in shares', () {
      final breakdown = calculator.breakdown(transactions, {
        2: aCategory(id: 2, name: 'Rent'),
      });

      expect(breakdown.single.share, 0.6);
    });
  });
}
