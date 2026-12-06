import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:personal_finance_management/features/categories/domain/repositories/category_repository.dart';
import 'package:personal_finance_management/features/categories/domain/repositories/category_usage_checker.dart';
import 'package:personal_finance_management/features/categories/domain/usecases/delete_category.dart';

class _MockCategoryRepository extends Mock implements CategoryRepository {}

class _MockUsageChecker extends Mock implements CategoryUsageChecker {}

void main() {
  late _MockCategoryRepository categories;
  late _MockUsageChecker transactionsUsage;
  late _MockUsageChecker budgetsUsage;
  late DeleteCategory deleteCategory;

  setUp(() {
    categories = _MockCategoryRepository();
    transactionsUsage = _MockUsageChecker();
    budgetsUsage = _MockUsageChecker();
    deleteCategory = DeleteCategory(categories, [
      transactionsUsage,
      budgetsUsage,
    ]);
    when(() => categories.archive(any())).thenAnswer((_) async {});
    when(() => categories.delete(any())).thenAnswer((_) async {});
    when(() => transactionsUsage.isCategoryInUse(any()))
        .thenAnswer((_) async => false);
    when(() => budgetsUsage.isCategoryInUse(any()))
        .thenAnswer((_) async => false);
  });

  test('deletes a category nothing refers to', () async {
    expect(await deleteCategory(3), CategoryDeletionResult.deleted);

    verify(() => categories.delete(3)).called(1);
    verifyNever(() => categories.archive(any()));
  });

  test('archives a category that any feature still uses', () async {
    when(() => budgetsUsage.isCategoryInUse(3)).thenAnswer((_) async => true);

    expect(await deleteCategory(3), CategoryDeletionResult.archived);

    verify(() => categories.archive(3)).called(1);
    verifyNever(() => categories.delete(any()));
  });

  test('stops asking once one checker reports usage', () async {
    when(() => transactionsUsage.isCategoryInUse(3))
        .thenAnswer((_) async => true);

    await deleteCategory(3);

    verifyNever(() => budgetsUsage.isCategoryInUse(any()));
  });
}
