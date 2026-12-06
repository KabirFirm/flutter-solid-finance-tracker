import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/year_month.dart';
import 'package:personal_finance_management/features/categories/domain/repositories/category_usage_checker.dart';

import '../helpers/test_data.dart';

/// Records one use of a category in a month, in the store the checker
/// reads, and returns a function that removes that use again.
typedef AddCategoryUse = Future<Future<void> Function()> Function(
  int categoryId,
  YearMonth month,
);

typedef CategoryUsageFixture = ({
  CategoryUsageChecker checker,
  AddCategoryUse addUse,
});

/// The behaviour documented on [CategoryUsageChecker]: true exactly while
/// at least one stored record refers to the category, in any month.
void categoryUsageCheckerContract({
  required Future<CategoryUsageFixture> Function() create,
  Future<void> Function()? dispose,
}) {
  late CategoryUsageFixture fixture;

  setUp(() async => fixture = await create());
  if (dispose != null) tearDown(dispose);

  Future<bool> inUse(int categoryId) =>
      fixture.checker.isCategoryInUse(categoryId);

  test('a category nothing refers to is not in use', () async {
    expect(await inUse(1), isFalse);
  });

  test('a referenced category is in use; others are not', () async {
    await fixture.addUse(1, march2026);

    expect(await inUse(1), isTrue);
    expect(await inUse(2), isFalse);
  });

  test('a use in any month counts', () async {
    await fixture.addUse(1, const YearMonth(year: 2019, month: 1));

    expect(await inUse(1), isTrue);
  });

  test('stays in use until the last reference is removed', () async {
    final removeFirst = await fixture.addUse(1, march2026);
    final removeSecond = await fixture.addUse(1, march2026.previous());

    await removeFirst();
    expect(await inUse(1), isTrue);

    await removeSecond();
    expect(await inUse(1), isFalse);
  });
}
