import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/app_exception.dart';
import 'package:personal_finance_management/features/categories/domain/usecases/save_category.dart';

import '../../../fakes/in_memory_category_repository.dart';
import '../../../helpers/test_data.dart';

/// The category-name rules live in the domain (they used to sit in
/// `CategoriesCubit`), so every caller gets the same checks.
void main() {
  late InMemoryCategoryRepository categories;
  late SaveCategory saveCategory;

  setUp(() {
    categories = InMemoryCategoryRepository();
    saveCategory = SaveCategory(categories);
  });

  Matcher rejects(String message) => throwsA(
    isA<ValidationException>().having(
      (e) => e.messageFor(CategoryFields.name),
      'name message',
      message,
    ),
  );

  test('stores the category with its name trimmed', () async {
    final id = await saveCategory(aCategory(name: '  Pets  '));

    expect((await categories.getById(id))!.name, 'Pets');
  });

  test('renames an existing category in place', () async {
    final id = await saveCategory(aCategory(name: 'Pets'));

    await saveCategory(aCategory(id: id, name: 'Pet care'));

    expect((await categories.watchAll().first).single.name, 'Pet care');
  });

  test('rejects a blank name and stores nothing', () async {
    await expectLater(
      saveCategory(aCategory(name: '   ')),
      rejects('Enter a name.'),
    );
    expect(await categories.watchAll().first, isEmpty);
  });

  test('accepts exactly the maximum length, rejects one more', () async {
    final max = 'x' * SaveCategory.maxNameLength;

    await saveCategory(aCategory(name: max));
    await expectLater(
      saveCategory(aCategory(name: '${max}y')),
      rejects('Use at most 30 characters.'),
    );
  });

  test('the length is checked after trimming', () async {
    final max = 'x' * SaveCategory.maxNameLength;

    expect(await saveCategory(aCategory(name: ' $max ')), isPositive);
  });
}
