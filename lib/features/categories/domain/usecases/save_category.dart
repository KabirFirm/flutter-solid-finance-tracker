import '../../../../core/domain/app_exception.dart';
import '../entities/category_entity.dart';
import '../repositories/category_repository.dart';

abstract final class CategoryFields {
  static const name = 'name';
}

/// Creates or renames a category after checking its name.
class SaveCategory {
  SaveCategory(this._categories);

  final CategoryRepository _categories;

  static const maxNameLength = 30;

  /// Stores [category] with its name trimmed and returns its id. Throws a
  /// [ValidationException] when the name is blank or too long.
  Future<int> call(CategoryEntity category) async {
    final name = category.name.trim();
    if (name.isEmpty) {
      throw ValidationException.single(
        field: CategoryFields.name,
        message: 'Enter a name.',
      );
    }
    if (name.length > maxNameLength) {
      throw ValidationException.single(
        field: CategoryFields.name,
        message: 'Use at most $maxNameLength characters.',
      );
    }
    return _categories.save(category.copyWith(name: name));
  }
}
