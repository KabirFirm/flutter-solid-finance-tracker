import 'package:isar_community/isar.dart';

import '../../../../core/data/storage_guard.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/repositories/category_repository.dart';
import '../mappers/category_mapper.dart';
import '../models/category_model.dart';

class IsarCategoryRepository implements CategoryRepository {
  IsarCategoryRepository(this._isar);

  final Isar _isar;

  IsarCollection<CategoryModel> get _categories => _isar.categoryModels;

  @override
  Stream<List<CategoryEntity>> watchAll({bool includeArchived = false}) =>
      guardStorageStream(
        () => _categories
            .filter()
            .optional(
              !includeArchived,
              (query) => query.isArchivedEqualTo(false),
            )
            .watch(fireImmediately: true)
            .map(_toSortedEntities),
      );

  @override
  Future<CategoryEntity?> getById(int id) =>
      guardStorage(() async => (await _categories.get(id))?.toEntity());

  @override
  Future<int> save(CategoryEntity category) => guardStorage(
    () => _isar.writeTxn(() => _categories.put(category.toModel())),
  );

  @override
  Future<void> archive(int id) => guardStorage(
    () => _isar.writeTxn(() async {
      final model = await _categories.get(id);
      if (model == null) return;
      await _categories.put(model..isArchived = true);
    }),
  );

  @override
  Future<void> delete(int id) =>
      guardStorage(() => _isar.writeTxn(() => _categories.delete(id)));

  static List<CategoryEntity> _toSortedEntities(List<CategoryModel> models) =>
      models.map((model) => model.toEntity()).toList()
        ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
}
