import '../../../../core/domain/combine_latest.dart';
import '../../../../core/domain/year_month.dart';
import '../../../categories/domain/repositories/category_repository.dart';
import '../../../transactions/domain/calculators/category_expense_calculator.dart';
import '../../../transactions/domain/entities/transaction_filter.dart';
import '../../../transactions/domain/repositories/transaction_repository.dart';
import '../calculators/budget_utilization_calculator.dart';
import '../entities/budget_progress.dart';
import '../repositories/budget_repository.dart';

/// Live progress of every budget in one month, sorted by category name.
class WatchBudgetProgress {
  WatchBudgetProgress(
    this._budgets,
    this._categories,
    this._transactions, {
    this._utilization = const BudgetUtilizationCalculator(),
    this._expenses = const CategoryExpenseCalculator(),
  });

  final BudgetReader _budgets;
  final CategoryReader _categories;
  final TransactionReader _transactions;
  final BudgetUtilizationCalculator _utilization;
  final CategoryExpenseCalculator _expenses;

  Stream<List<BudgetProgress>> call(YearMonth month) => combineLatest3(
    _budgets.watchForMonth(month),
    _categories.watchAll(),
    _transactions.watch(TransactionFilter.month(month)),
    (budgets, categories, transactions) => _utilization.calculate(
      budgets: budgets,
      categoriesById: {for (final c in categories) c.id!: c},
      spentByCategory: _expenses.totalsByCategory(transactions),
    ),
  );
}
