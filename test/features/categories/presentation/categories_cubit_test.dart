import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:personal_finance_management/features/categories/domain/repositories/category_usage_checker.dart';
import 'package:personal_finance_management/features/categories/domain/usecases/delete_category.dart';
import 'package:personal_finance_management/features/categories/presentation/cubit/categories_cubit.dart';
import 'package:personal_finance_management/features/categories/presentation/cubit/categories_state.dart';

import '../../../fakes/in_memory_category_repository.dart';
import '../../../helpers/test_data.dart';

class _MockUsageChecker extends Mock implements CategoryUsageChecker {}

void main() {
  late InMemoryCategoryRepository categories;
  late _MockUsageChecker usage;
  late CategoriesCubit cubit;

  setUp(() {
    categories = InMemoryCategoryRepository();
    usage = _MockUsageChecker();
    when(() => usage.isCategoryInUse(any())).thenAnswer((_) async => false);
    cubit = CategoriesCubit(categories, DeleteCategory(categories, [usage]))
      ..watch();
  });

  tearDown(() => cubit.close());

  test('save trims the name and stores the category', () async {
    expect(await cubit.save(aCategory(name: '  Pets ')), isNull);
    await pumpEventQueue();

    final state = cubit.state as CategoriesLoaded;
    expect(state.categories.single.name, 'Pets');
  });

  test('save rejects a blank or overly long name', () async {
    expect(await cubit.save(aCategory(name: '   ')), 'Enter a name.');
    expect(await cubit.save(aCategory(name: 'x' * 31)), isNotNull);
  });

  test('delete reports whether the category was archived', () async {
    final unused = await categories.save(aCategory(id: 1, name: 'Unused'));
    final used = await categories.save(aCategory(id: 2, name: 'Used'));
    when(() => usage.isCategoryInUse(used)).thenAnswer((_) async => true);

    expect(
      await cubit.delete(aCategory(id: unused, name: 'Unused')),
      '"Unused" deleted',
    );
    expect(
      await cubit.delete(aCategory(id: used, name: 'Used')),
      contains('archived'),
    );
  });
}
