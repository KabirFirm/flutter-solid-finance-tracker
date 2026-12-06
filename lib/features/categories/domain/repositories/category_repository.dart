import '../entities/category.dart';

/// Stores categories.
///
/// Contract shared by every implementation (checked by
/// `test/contracts/category_repository_contract.dart`):
/// * `watchAll` emits the current list as soon as it is listened to, then
///   again after every change. The list is sorted by name, ignoring case.
/// * Archived categories are left out unless `includeArchived` is true.
/// * `save` inserts when the id is null and returns the new id; otherwise it
///   replaces the stored category with that id.
/// * `archive` and `delete` do nothing when the id is unknown.
abstract interface class CategoryRepository {
  Stream<List<Category>> watchAll({bool includeArchived = false});

  Future<Category?> getById(int id);

  Future<int> save(Category category);

  Future<void> archive(int id);

  Future<void> delete(int id);
}
