import 'package:personal_finance_management/core/domain/year_month.dart';
import 'package:personal_finance_management/features/budgets/domain/entities/budget_entity.dart';
import 'package:personal_finance_management/features/budgets/domain/repositories/budget_repository.dart';
import 'package:personal_finance_management/features/categories/domain/repositories/category_usage_checker.dart';

import 'in_memory_category_usage.dart';
import 'in_memory_store.dart';

class InMemoryBudgetRepository implements BudgetRepository {
  // Keyed by (category, month), the budget's natural key.
  final _budgets = <(int, YearMonth), BudgetEntity>{};
  final _store = InMemoryStore<void>();

  /// Stands in for `IsarBudgetCategoryUsage`: a budget in any month counts.
  late final CategoryUsageChecker categoryUsage = InMemoryCategoryUsage(
    (categoryId) => _budgets.keys.any((key) => key.$1 == categoryId),
  );

  @override
  Stream<List<BudgetEntity>> watchForMonth(YearMonth month) => _store.watch(
    () => _budgets.values.where((budget) => budget.month == month).toList(),
  );

  @override
  Future<void> upsert(BudgetEntity budget) async {
    _budgets[(budget.categoryId, budget.month)] = budget;
    _store.notify();
  }

  @override
  Future<void> delete({
    required int categoryId,
    required YearMonth month,
  }) async {
    if (_budgets.remove((categoryId, month)) != null) _store.notify();
  }
}
