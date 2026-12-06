import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/core/domain/year_month.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_totals.dart';
import 'package:personal_finance_management/features/transactions/domain/services/transaction_aggregator.dart';

import '../../../helpers/test_data.dart';

void main() {
  const aggregator = TransactionAggregator();
  final transactions = [
    aTransaction(
      amountMinor: 500000,
      type: TransactionType.income,
      categoryId: 9,
    ),
    aTransaction(amountMinor: 1200, categoryId: 1),
    aTransaction(amountMinor: 800, categoryId: 1),
    aTransaction(amountMinor: 3000, categoryId: 2, date: DateTime(2026, 2, 3)),
  ];

  test('totals adds income and expense separately', () {
    final totals = aggregator.totals(transactions);

    expect(
      totals,
      const TransactionTotals(income: Money(500000), expense: Money(5000)),
    );
    expect(totals.balance, const Money(495000));
  });

  test('expensesByCategory ignores income', () {
    expect(aggregator.expensesByCategory(transactions), {
      1: const Money(2000),
      2: const Money(3000),
    });
  });

  test('totalsByMonth fills months that have no transactions', () {
    const january = YearMonth(year: 2026, month: 1);
    const february = YearMonth(year: 2026, month: 2);
    const march = YearMonth(year: 2026, month: 3);

    final result = aggregator.totalsByMonth(transactions, [
      january,
      february,
      march,
    ]);

    expect(result.keys, [january, february, march]);
    expect(result[january], TransactionTotals.empty);
    expect(result[february]!.expense, const Money(3000));
    expect(result[march]!.income, const Money(500000));
  });
}
