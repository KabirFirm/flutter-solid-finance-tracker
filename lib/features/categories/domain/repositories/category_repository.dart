import '../entities/category_entity.dart';

/// Read access to categories, used by validation rules and reports.
///
/// Contract shared by every implementation (checked by
/// `test/contracts/category_repository_contract.dart`):
/// * `watchAll` emits the current list as soon as it is listened to, then
///   again after every change. The list is sorted by name, ignoring case.
/// * Archived categories are left out unless `includeArchived` is true.
/// * `getById` returns archived categories too, and null for unknown ids.
/// * A storage failure is reported as a `StorageException` (a stream emits
///   it as an error); no database-specific error type leaks out. Checked
///   for Isar by `test/data/storage_error_handling_test.dart`.
abstract interface class CategoryReader {
  Stream<List<CategoryEntity>> watchAll({bool includeArchived = false});

  Future<CategoryEntity?> getById(int id);
}

/// Full access, used by the categories screen and `DeleteCategory`.
///
/// * `save` inserts when the id is null and returns the new id; otherwise it
///   replaces the stored category with that id.
/// * `archive` and `delete` do nothing when the id is unknown.
abstract interface class CategoryRepository implements CategoryReader {
  Future<int> save(CategoryEntity category);

  Future<void> archive(int id);

  Future<void> delete(int id);
}
