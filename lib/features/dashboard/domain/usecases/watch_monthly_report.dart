import '../../../../core/domain/combine_latest.dart';
import '../../../../core/domain/year_month.dart';
import '../../../categories/domain/repositories/category_repository.dart';
import '../../../transactions/domain/repositories/transaction_repository.dart';
import '../../../transactions/domain/services/transaction_aggregator.dart';
import '../entities/monthly_report.dart';

/// Live totals and spending-by-category for one month.
class WatchMonthlyReport {
  WatchMonthlyReport(
    this._transactions,
    this._categories, [
    this._aggregator = const TransactionAggregator(),
  ]);

  final TransactionReader _transactions;
  final CategoryRepository _categories;
  final TransactionAggregator _aggregator;

  Stream<MonthlyReport> call(YearMonth month) => combineLatest2(
    _transactions.watchInRange(month.range),
    // Archived categories still label older transactions.
    _categories.watchAll(includeArchived: true),
    (transactions, categories) {
      final totals = _aggregator.totals(transactions);
      final categoriesById = {
        for (final category in categories) category.id: category,
      };
      final spending = [
        for (final MapEntry(key: categoryId, value: amount)
            in _aggregator.expensesByCategory(transactions).entries)
          if (categoriesById[categoryId] case final category?)
            CategorySpending(
              category: category,
              amount: amount,
              share: amount.ratioOf(totals.expense),
            ),
      ]..sort((a, b) => b.amount.compareTo(a.amount));
      return MonthlyReport(month: month, totals: totals, spending: spending);
    },
  );
}
