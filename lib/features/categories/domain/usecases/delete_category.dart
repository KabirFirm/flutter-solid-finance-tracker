import '../repositories/category_repository.dart';
import '../repositories/category_usage_checker.dart';

enum CategoryDeletionResult { deleted, archived }

/// Removes a category without leaving dangling references.
///
/// Isar does not enforce foreign keys, so this rule does: a category that is
/// still referenced is archived (hidden but kept), otherwise it is deleted.
/// New features that reference categories add a [CategoryUsageChecker]
/// without changing this class.
class DeleteCategory {
  DeleteCategory(this._categories, this._usageCheckers);

  final CategoryRepository _categories;
  final List<CategoryUsageChecker> _usageCheckers;

  Future<CategoryDeletionResult> call(int categoryId) async {
    for (final checker in _usageCheckers) {
      if (await checker.isCategoryInUse(categoryId)) {
        await _categories.archive(categoryId);
        return CategoryDeletionResult.archived;
      }
    }
    await _categories.delete(categoryId);
    return CategoryDeletionResult.deleted;
  }
}
