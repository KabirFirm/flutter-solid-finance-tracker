import '../../../../core/domain/combine_latest.dart';
import '../../../../core/domain/money.dart';
import '../../../../core/domain/year_month.dart';
import '../../../categories/domain/repositories/category_repository.dart';
import '../../../transactions/domain/repositories/transaction_repository.dart';
import '../../../transactions/domain/services/transaction_aggregator.dart';
import '../entities/budget_progress.dart';
import '../repositories/budget_repository.dart';

/// Live progress of every budget for one month, sorted by category name.
///
/// Budgets whose category has been archived are left out.
class WatchBudgetProgress {
  WatchBudgetProgress(
    this._budgets,
    this._categories,
    this._transactions, [
    this._aggregator = const TransactionAggregator(),
  ]);

  final BudgetRepository _budgets;
  final CategoryRepository _categories;
  final TransactionReader _transactions;
  final TransactionAggregator _aggregator;

  Stream<List<BudgetProgress>> call(YearMonth month) => combineLatest3(
    _budgets.watchAll(),
    _categories.watchAll(),
    _transactions.watchInRange(month.range),
    (budgets, categories, transactions) {
      final categoriesById = {
        for (final category in categories) category.id: category,
      };
      final spentByCategory = _aggregator.expensesByCategory(transactions);
      return [
        for (final budget in budgets)
          if (categoriesById[budget.categoryId] case final category?)
            BudgetProgress(
              category: category,
              limit: budget.limit,
              spent: spentByCategory[budget.categoryId] ?? Money.zero,
            ),
      ]..sort(
        (a, b) => a.category.name.toLowerCase().compareTo(
          b.category.name.toLowerCase(),
        ),
      );
    },
  );
}
