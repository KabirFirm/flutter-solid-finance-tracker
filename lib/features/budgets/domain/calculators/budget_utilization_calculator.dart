import '../../../../core/domain/money.dart';
import '../../../categories/domain/entities/category_entity.dart';
import '../entities/budget_entity.dart';
import '../entities/budget_progress.dart';

/// Compares budgets with what was spent. Pure arithmetic, no I/O.
class BudgetUtilizationCalculator {
  const BudgetUtilizationCalculator();

  /// One [BudgetProgress] per budget whose category is active, sorted by
  /// category name. [spentByCategory] maps category ids to amounts spent.
  List<BudgetProgress> calculate({
    required Iterable<BudgetEntity> budgets,
    required Map<int, CategoryEntity> categoriesById,
    required Map<int, Money> spentByCategory,
  }) =>
      [
        for (final budget in budgets)
          if (categoriesById[budget.categoryId] case final category?
              when !category.isArchived)
            BudgetProgress(
              category: category,
              limit: budget.monthlyLimit,
              spent: spentByCategory[budget.categoryId] ?? Money.zero,
            ),
      ]..sort(
        (a, b) => a.category.name.toLowerCase().compareTo(
          b.category.name.toLowerCase(),
        ),
      );
}
