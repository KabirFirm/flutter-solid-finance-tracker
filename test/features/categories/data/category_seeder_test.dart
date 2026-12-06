import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/features/categories/data/category_seeder.dart';

import '../../../fakes/in_memory_category_repository.dart';
import '../../../helpers/test_data.dart';

void main() {
  test('adds the default categories to an empty store', () async {
    final repository = InMemoryCategoryRepository();

    await CategorySeeder(repository).seedIfEmpty();

    expect(
      await repository.watchAll().first,
      hasLength(CategorySeeder.defaults.length),
    );
  });

  test('leaves existing categories alone, archived ones included', () async {
    final repository = InMemoryCategoryRepository();
    final id = await repository.save(aCategory());
    await repository.archive(id);

    await CategorySeeder(repository).seedIfEmpty();

    expect(
      await repository.watchAll(includeArchived: true).first,
      hasLength(1),
    );
  });
}
