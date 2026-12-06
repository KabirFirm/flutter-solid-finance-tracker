import '../entities/budget.dart';

/// Stores budgets.
///
/// Contract shared by every implementation (checked by
/// `test/contracts/budget_repository_contract.dart`):
/// * `watchAll` emits the current list as soon as it is listened to, then
///   again after every change.
/// * `upsert` replaces any existing budget for the same category.
/// * `deleteForCategory` does nothing when the category has no budget.
abstract interface class BudgetRepository {
  Stream<List<Budget>> watchAll();

  Future<void> upsert(Budget budget);

  Future<void> deleteForCategory(int categoryId);
}
