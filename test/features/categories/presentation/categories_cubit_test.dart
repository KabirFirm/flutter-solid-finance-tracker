import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:personal_finance_management/core/domain/app_exception.dart';
import 'package:personal_finance_management/features/categories/domain/repositories/category_usage_checker.dart';
import 'package:personal_finance_management/features/categories/domain/usecases/delete_category.dart';
import 'package:personal_finance_management/features/categories/domain/usecases/save_category.dart';
import 'package:personal_finance_management/features/categories/presentation/cubit/categories_cubit.dart';
import 'package:personal_finance_management/features/categories/presentation/cubit/categories_state.dart';

import '../../../fakes/in_memory_category_repository.dart';
import '../../../helpers/mocks.dart';
import '../../../helpers/test_data.dart';

class _MockUsageChecker extends Mock implements CategoryUsageChecker {}

void main() {
  setUpAll(() => registerFallbackValue(aCategory()));

  late InMemoryCategoryRepository categories;
  late _MockUsageChecker usage;

  setUp(() {
    categories = InMemoryCategoryRepository();
    usage = _MockUsageChecker();
    when(() => usage.isCategoryInUse(any())).thenAnswer((_) async => false);
  });

  CategoriesCubit build() => CategoriesCubit(
    categories,
    SaveCategory(categories),
    DeleteCategory(categories, [usage]),
  );

  test('needs only read access; changes go through use cases', () async {
    // A read-only double compiles here: the cubit cannot archive or delete
    // behind DeleteCategory's back.
    final reader = MockCategoryReader();
    when(reader.watchAll).thenAnswer((_) => Stream.value([aCategory(id: 1)]));
    final cubit = CategoriesCubit(
      reader,
      SaveCategory(categories),
      DeleteCategory(categories, [usage]),
    )..watch();
    await pumpEventQueue();

    expect(cubit.state, isA<CategoriesLoaded>());
    expect(await cubit.save(aCategory(name: ' ')), 'Enter a name.');
    await cubit.close();
  });

  test('starts loading', () {
    expect(build().state, const CategoriesState.loading());
  });

  blocTest<CategoriesCubit, CategoriesState>(
    'no categories is the empty state',
    build: build,
    act: (cubit) => cubit.watch(),
    expect: () => [const CategoriesState.empty()],
  );

  blocTest<CategoriesCubit, CategoriesState>(
    'lists categories and follows changes',
    build: build,
    act: (cubit) async {
      cubit.watch();
      await pumpEventQueue();
      await categories.save(aCategory(name: 'Pets'));
    },
    expect: () => [
      const CategoriesState.empty(),
      isA<CategoriesLoaded>().having(
        (s) => s.categories.single.name,
        'name',
        'Pets',
      ),
    ],
  );

  blocTest<CategoriesCubit, CategoriesState>(
    'watching twice subscribes once',
    build: () {
      final repository = MockCategoryRepository();
      when(repository.watchAll).thenAnswer((_) => Stream.value([]));
      return CategoriesCubit(
        repository,
        SaveCategory(repository),
        DeleteCategory(repository, const []),
      );
    },
    act: (cubit) => cubit
      ..watch()
      ..watch(),
    expect: () => [const CategoriesState.empty()],
  );

  blocTest<CategoriesCubit, CategoriesState>(
    'a storage failure becomes the failure state',
    build: () {
      final repository = MockCategoryRepository();
      when(repository.watchAll).thenAnswer(
        (_) => Stream.error(const StorageException('Disk is full.')),
      );
      return CategoriesCubit(
        repository,
        SaveCategory(repository),
        DeleteCategory(repository, const []),
      );
    },
    act: (cubit) => cubit.watch(),
    expect: () => [const CategoriesState.failure('Disk is full.')],
  );

  group('save', () {
    test('trims the name and stores the category', () async {
      final cubit = build()..watch();

      expect(await cubit.save(aCategory(name: '  Pets ')), isNull);

      expect((await categories.getById(1))!.name, 'Pets');
      await cubit.close();
    });

    test('rejects a blank or overly long name without saving', () async {
      final cubit = build();

      expect(await cubit.save(aCategory(name: '   ')), 'Enter a name.');
      expect(await cubit.save(aCategory(name: 'x' * 31)), isNotNull);
      expect(await categories.watchAll().first, isEmpty);
    });

    test('a storage failure is returned as a message', () async {
      final repository = MockCategoryRepository();
      when(() => repository.save(any()))
          .thenThrow(const StorageException('Disk is full.'));
      final cubit = CategoriesCubit(
        repository,
        SaveCategory(repository),
        DeleteCategory(repository, const []),
      );

      expect(await cubit.save(aCategory()), 'Disk is full.');
    });
  });

  group('delete', () {
    test('reports whether the category was deleted or archived', () async {
      final unused = await categories.save(aCategory(id: 1, name: 'Unused'));
      final used = await categories.save(aCategory(id: 2, name: 'Used'));
      when(() => usage.isCategoryInUse(used)).thenAnswer((_) async => true);
      final cubit = build();

      expect(
        await cubit.delete(aCategory(id: unused, name: 'Unused')),
        '"Unused" deleted',
      );
      expect(
        await cubit.delete(aCategory(id: used, name: 'Used')),
        contains('archived'),
      );
      expect((await categories.getById(used))!.isArchived, isTrue);
    });

    test('a failure is returned as a message', () async {
      when(() => usage.isCategoryInUse(any()))
          .thenThrow(const StorageException('Disk is full.'));

      expect(await build().delete(aCategory(id: 1)), 'Disk is full.');
    });
  });
}
