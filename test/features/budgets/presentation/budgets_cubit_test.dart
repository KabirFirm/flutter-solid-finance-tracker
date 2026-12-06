import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/core/domain/year_month.dart';
import 'package:personal_finance_management/features/budgets/domain/usecases/watch_budget_progress.dart';
import 'package:personal_finance_management/features/budgets/presentation/cubit/budgets_cubit.dart';
import 'package:personal_finance_management/features/budgets/presentation/cubit/budgets_state.dart';

import '../../../fakes/in_memory_budget_repository.dart';
import '../../../fakes/in_memory_category_repository.dart';
import '../../../fakes/in_memory_transaction_repository.dart';
import '../../../helpers/test_data.dart';

void main() {
  late InMemoryCategoryRepository categories;
  late InMemoryBudgetRepository budgets;
  late BudgetsCubit cubit;

  setUp(() {
    categories = InMemoryCategoryRepository();
    budgets = InMemoryBudgetRepository();
    final transactions = InMemoryTransactionRepository();
    cubit = BudgetsCubit(
      WatchBudgetProgress(budgets, categories, transactions),
      budgets,
      categories,
    )..watchMonth(const YearMonth(year: 2026, month: 3));
  });

  tearDown(() => cubit.close());

  test('offers only expense categories without a budget', () async {
    final rent = await categories.save(aCategory(name: 'Rent'));
    await categories.save(aCategory(name: 'Dining'));
    await categories.save(
      aCategory(name: 'Salary', type: TransactionType.income),
    );

    expect(await cubit.setLimit(rent, const Money(90000)), isNull);
    await pumpEventQueue();

    final state = cubit.state as BudgetsLoaded;
    expect(state.progress.single.category.name, 'Rent');
    expect(state.unbudgetedCategories.map((c) => c.name), ['Dining']);
  });

  test('rejects a zero limit and removes budgets', () async {
    final rent = await categories.save(aCategory(name: 'Rent'));

    expect(await cubit.setLimit(rent, Money.zero), isNotNull);
    await cubit.setLimit(rent, const Money(100));
    expect(await cubit.remove(rent), isNull);
    await pumpEventQueue();

    expect((cubit.state as BudgetsLoaded).progress, isEmpty);
  });
}
