import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/features/budgets/domain/entities/budget.dart';
import 'package:personal_finance_management/features/budgets/domain/repositories/budget_repository.dart';

/// The behaviour documented on [BudgetRepository].
void budgetRepositoryContract({
  required Future<BudgetRepository> Function() create,
  Future<void> Function()? dispose,
}) {
  late BudgetRepository repository;

  setUp(() async => repository = await create());
  if (dispose != null) tearDown(dispose);

  test('upsert replaces the budget of the same category', () async {
    await repository.upsert(const Budget(categoryId: 1, limit: Money(10000)));
    await repository.upsert(const Budget(categoryId: 1, limit: Money(20000)));
    await repository.upsert(const Budget(categoryId: 2, limit: Money(5000)));

    final budgets = await repository.watchAll().first;

    expect(
      budgets,
      unorderedEquals([
        const Budget(categoryId: 1, limit: Money(20000)),
        const Budget(categoryId: 2, limit: Money(5000)),
      ]),
    );
  });

  test(
    'deleteForCategory removes it; unknown categories are ignored',
    () async {
      await repository.upsert(const Budget(categoryId: 1, limit: Money(10000)));

      await repository.deleteForCategory(1);
      await repository.deleteForCategory(42);

      expect(await repository.watchAll().first, isEmpty);
    },
  );

  test('watchAll emits immediately and again after changes', () async {
    final expectation = expectLater(
      repository.watchAll().map((list) => list.length),
      emitsInOrder([0, 1]),
    );
    await pumpEventQueue();
    await repository.upsert(const Budget(categoryId: 1, limit: Money(100)));

    await expectation;
  });
}
