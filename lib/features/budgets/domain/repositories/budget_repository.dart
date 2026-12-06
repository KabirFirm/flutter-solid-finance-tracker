import '../../../../core/domain/year_month.dart';
import '../entities/budget_entity.dart';

/// Read access to budgets, used by reports and progress tracking.
///
/// Contract shared by every implementation (checked by
/// `test/contracts/budget_repository_contract.dart`):
/// * `watchForMonth` emits that month's budgets as soon as it is listened
///   to, then again after every change. Order is unspecified.
/// * A storage failure is reported as a `StorageException` (a stream emits
///   it as an error); no database-specific error type leaks out. Checked
///   for Isar by `test/data/storage_error_handling_test.dart`.
abstract interface class BudgetReader {
  Stream<List<BudgetEntity>> watchForMonth(YearMonth month);
}

/// Full access.
///
/// * `upsert` replaces any budget with the same category and month.
/// * `delete` does nothing when there is no such budget.
abstract interface class BudgetRepository implements BudgetReader {
  Future<void> upsert(BudgetEntity budget);

  Future<void> delete({required int categoryId, required YearMonth month});
}
