import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/features/budgets/domain/repositories/budget_repository.dart';

import '../helpers/test_data.dart';

/// The behaviour documented on [BudgetReader] and [BudgetRepository].
void budgetRepositoryContract({
  required Future<BudgetRepository> Function() create,
  Future<void> Function()? dispose,
}) {
  late BudgetRepository repository;
  final april = march2026.next();

  setUp(() async => repository = await create());
  if (dispose != null) tearDown(dispose);

  test('upsert replaces the budget of the same category and month', () async {
    await repository.upsert(aBudget(categoryId: 1, limitMinor: 100));
    await repository.upsert(aBudget(categoryId: 1, limitMinor: 200));
    await repository.upsert(aBudget(categoryId: 2, limitMinor: 50));

    expect(
      await repository.watchForMonth(march2026).first,
      unorderedEquals([
        aBudget(categoryId: 1, limitMinor: 200),
        aBudget(categoryId: 2, limitMinor: 50),
      ]),
    );
  });

  test('budgets of different months are independent', () async {
    await repository.upsert(aBudget(categoryId: 1, limitMinor: 100));
    await repository.upsert(
      aBudget(categoryId: 1, month: april, limitMinor: 300),
    );

    expect(await repository.watchForMonth(march2026).first, [
      aBudget(categoryId: 1, limitMinor: 100),
    ]);
    expect(await repository.watchForMonth(april).first, [
      aBudget(categoryId: 1, month: april, limitMinor: 300),
    ]);
  });

  test('delete removes only that month; unknown budgets are ignored', () async {
    await repository.upsert(aBudget(categoryId: 1));
    await repository.upsert(aBudget(categoryId: 1, month: april));

    await repository.delete(categoryId: 1, month: march2026);
    await repository.delete(categoryId: 42, month: march2026);

    expect(await repository.watchForMonth(march2026).first, isEmpty);
    expect(await repository.watchForMonth(april).first, hasLength(1));
  });

  test('watchForMonth emits immediately and again after changes', () async {
    final expectation = expectLater(
      repository.watchForMonth(march2026).map((list) => list.length),
      emitsInOrder([0, 1]),
    );
    await pumpEventQueue();
    await repository.upsert(aBudget());

    await expectation;
  });
}
