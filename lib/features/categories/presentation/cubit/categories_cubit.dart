import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/error_message.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/repositories/category_repository.dart';
import '../../domain/usecases/delete_category.dart';
import '../../domain/usecases/save_category.dart';
import 'categories_state.dart';

/// Active categories. Reads through [CategoryReader]; every change goes
/// through a use case, so the name rules ([SaveCategory]) and the
/// archive-or-delete rule ([DeleteCategory]) cannot be bypassed from here.
class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit(this._categories, this._saveCategory, this._deleteCategory)
    : super(const CategoriesState.loading());

  final CategoryReader _categories;
  final SaveCategory _saveCategory;
  final DeleteCategory _deleteCategory;
  StreamSubscription<List<CategoryEntity>>? _subscription;

  /// Starts watching. Calling it again while watching does nothing.
  void watch() {
    _subscription ??= _categories.watchAll().listen(
      (categories) => emit(
        categories.isEmpty
            ? const CategoriesState.empty()
            : CategoriesState.loaded(categories),
      ),
      onError: (Object error) =>
          emit(CategoriesState.failure(errorMessageOf(error))),
    );
  }

  /// Returns an error message, or null when saved.
  Future<String?> save(CategoryEntity category) async {
    try {
      await _saveCategory(category);
      return null;
    } catch (error) {
      return errorMessageOf(error);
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
    } catch (error) {
      return errorMessageOf(error);
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
