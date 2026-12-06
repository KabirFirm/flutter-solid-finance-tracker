import '../../../../core/domain/money.dart';
import '../../../../core/domain/transaction_type.dart';
import '../../../../core/domain/year_month.dart';
import '../entities/transaction_entity.dart';
import '../entities/transaction_totals.dart';

/// Adds up income and expenses. Pure arithmetic, no I/O.
class IncomeExpenseCalculator {
  const IncomeExpenseCalculator();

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

  /// Totals for each month in [months], in that order. Months without
  /// transactions get [TransactionTotals.empty]; transactions outside
  /// [months] are ignored.
  Map<YearMonth, TransactionTotals> monthlyTotals(
    Iterable<TransactionEntity> transactions,
    List<YearMonth> months,
  ) {
    final grouped = <YearMonth, List<TransactionEntity>>{
      for (final month in months) month: [],
    };
    for (final transaction in transactions) {
      grouped[YearMonth.fromDate(transaction.transactionDate)]?.add(
        transaction,
      );
    }
    return grouped.map((month, items) => MapEntry(month, totals(items)));
  }
}
