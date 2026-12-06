import 'package:personal_finance_management/features/categories/domain/entities/category_entity.dart';
import 'package:personal_finance_management/features/categories/domain/repositories/category_repository.dart';

import 'in_memory_store.dart';

class InMemoryCategoryRepository implements CategoryRepository {
  final _store = InMemoryStore<CategoryEntity>();

  @override
  Stream<List<CategoryEntity>> watchAll({bool includeArchived = false}) =>
      _store.watch(
        () =>
            _store.items.values
                .where((category) => includeArchived || !category.isArchived)
                .toList()
              ..sort(
                (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
              ),
      );

  @override
  Future<CategoryEntity?> getById(int id) async => _store.items[id];

  @override
  Future<int> save(CategoryEntity category) async {
    final id = category.id ?? _store.nextId();
    _store
      ..reserveId(id)
      ..items[id] = category.copyWith(id: id)
      ..notify();
    return id;
  }

  @override
  Future<void> archive(int id) async {
    final category = _store.items[id];
    if (category == null) return;
    _store
      ..items[id] = category.copyWith(isArchived: true)
      ..notify();
  }

  @override
  Future<void> delete(int id) async {
    if (_store.items.remove(id) != null) _store.notify();
  }
}
