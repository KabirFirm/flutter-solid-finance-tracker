import 'package:personal_finance_management/features/budgets/domain/entities/budget.dart';
import 'package:personal_finance_management/features/budgets/domain/repositories/budget_repository.dart';

import 'in_memory_store.dart';

class InMemoryBudgetRepository implements BudgetRepository {
  // Keyed by category id, which is the budget's natural key.
  final _store = InMemoryStore<Budget>();

  @override
  Stream<List<Budget>> watchAll() =>
      _store.watch(() => _store.items.values.toList());

  @override
  Future<void> upsert(Budget budget) async {
    _store
      ..items[budget.categoryId] = budget
      ..notify();
  }

  @override
  Future<void> deleteForCategory(int categoryId) async {
    if (_store.items.remove(categoryId) != null) _store.notify();
  }
}
