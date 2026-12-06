import '../../../../core/domain/money.dart';
import '../../../../core/domain/transaction_type.dart';
import '../../../../core/domain/year_month.dart';
import '../entities/transaction_entity.dart';
import '../entities/transaction_totals.dart';

/// Pure arithmetic over transactions. No I/O, so it is tested without mocks.
class TransactionAggregator {
  const TransactionAggregator();

  TransactionTotals totals(Iterable<TransactionEntity> transactions) {
    var income = Money.zero;
    var expense = Money.zero;
    for (final transaction in transactions) {
      switch (transaction.type) {
        case TransactionType.income:
          income += transaction.amount;
        case TransactionType.expense:
          expense += transaction.amount;
      }
    }
    return TransactionTotals(income: income, expense: expense);
  }

  /// Total spent per category id. Income is ignored.
  Map<int, Money> expensesByCategory(Iterable<TransactionEntity> transactions) {
    final result = <int, Money>{};
    for (final transaction in transactions) {
      if (transaction.type != TransactionType.expense) continue;
      result.update(
        transaction.categoryId,
        (total) => total + transaction.amount,
        ifAbsent: () => transaction.amount,
      );
    }
    return result;
  }

  /// Totals for each month in [months], including months with no
  /// transactions, in the same order as [months].
  Map<YearMonth, TransactionTotals> totalsByMonth(
    Iterable<TransactionEntity> transactions,
    List<YearMonth> months,
  ) {
    final grouped = <YearMonth, List<TransactionEntity>>{
      for (final month in months) month: [],
    };
    for (final transaction in transactions) {
      grouped[YearMonth.fromDate(transaction.date)]?.add(transaction);
    }
    return grouped.map((month, items) => MapEntry(month, totals(items)));
  }
}
