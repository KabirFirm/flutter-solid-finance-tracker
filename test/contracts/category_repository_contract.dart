import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/features/categories/domain/repositories/category_repository.dart';

import '../helpers/test_data.dart';

/// The behaviour documented on [CategoryRepository].
void categoryRepositoryContract({
  required Future<CategoryRepository> Function() create,
  Future<void> Function()? dispose,
}) {
  late CategoryRepository repository;

  setUp(() async => repository = await create());
  if (dispose != null) tearDown(dispose);

  test('save assigns an id and getById returns the category', () async {
    final id = await repository.save(aCategory(name: 'Rent'));

    expect(await repository.getById(id), aCategory(id: id, name: 'Rent'));
  });

  test('save with an existing id replaces the category', () async {
    final id = await repository.save(aCategory(name: 'Rent'));

    await repository.save(aCategory(id: id, name: 'Housing'));

    expect((await repository.getById(id))!.name, 'Housing');
  });

  test('watchAll sorts by name ignoring case', () async {
    await repository.save(aCategory(name: 'travel'));
    await repository.save(aCategory(name: 'Bills'));
    await repository.save(aCategory(name: 'Dining'));

    final names = (await repository.watchAll().first).map((c) => c.name);

    expect(names, ['Bills', 'Dining', 'travel']);
  });

  test(
    'archive hides the category unless archived ones are asked for',
    () async {
      final id = await repository.save(aCategory(name: 'Old'));

      await repository.archive(id);

      expect(await repository.watchAll().first, isEmpty);
      final all = await repository.watchAll(includeArchived: true).first;
      expect(all.single.isArchived, isTrue);
    },
  );

  test('delete removes the category; unknown ids are ignored', () async {
    final id = await repository.save(aCategory());

    await repository.delete(id);
    await repository.delete(999);
    await repository.archive(999);

    expect(await repository.getById(id), isNull);
  });

  test('watchAll emits immediately and again after changes', () async {
    final expectation = expectLater(
      repository.watchAll().map((list) => list.length),
      emitsInOrder([0, 1]),
    );
    await pumpEventQueue();
    await repository.save(aCategory());

    await expectation;
  });
}
