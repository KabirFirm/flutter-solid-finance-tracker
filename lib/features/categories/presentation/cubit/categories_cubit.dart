import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/domain/app_exception.dart';
import '../../../../core/presentation/error_message.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/repositories/category_repository.dart';
import '../../domain/usecases/delete_category.dart';
import 'categories_state.dart';

/// Active categories. Saving goes straight to the repository; deleting goes
/// through [DeleteCategory] because it carries a business rule.
class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit(this._categories, this._deleteCategory)
    : super(const CategoriesState.loading());

  final CategoryRepository _categories;
  final DeleteCategory _deleteCategory;
  StreamSubscription<List<CategoryEntity>>? _subscription;

  static const maxNameLength = 30;

  void watch() {
    _subscription?.cancel();
    _subscription = _categories.watchAll().listen(
      (categories) => emit(CategoriesState.loaded(categories)),
      onError: (Object error) =>
          emit(CategoriesState.failure(errorMessageOf(error))),
    );
  }

  /// Returns an error message, or null when saved.
  Future<String?> save(CategoryEntity category) async {
    final name = category.name.trim();
    if (name.isEmpty) return 'Enter a name.';
    if (name.length > maxNameLength) {
      return 'Use at most $maxNameLength characters.';
    }
    try {
      await _categories.save(category.copyWith(name: name));
      return null;
    } on AppException catch (error) {
      return error.message;
    }
  }

  /// Returns the message to show once the category is gone.
  Future<String> delete(CategoryEntity category) async {
    try {
      return switch (await _deleteCategory(category.id!)) {
        CategoryDeletionResult.deleted => '"${category.name}" deleted',
        CategoryDeletionResult.archived =>
          '"${category.name}" archived: it is still used, so past records keep it',
      };
    } on AppException catch (error) {
      return error.message;
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
