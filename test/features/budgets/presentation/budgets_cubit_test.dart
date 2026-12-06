import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:personal_finance_management/core/domain/app_exception.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/features/budgets/domain/usecases/copy_budgets_from_previous_month.dart';
import 'package:personal_finance_management/features/budgets/domain/usecases/set_budget.dart';
import 'package:personal_finance_management/features/budgets/domain/usecases/watch_budget_progress.dart';
import 'package:personal_finance_management/features/budgets/presentation/cubit/budgets_cubit.dart';
import 'package:personal_finance_management/features/budgets/presentation/cubit/budgets_state.dart';

import '../../../fakes/in_memory_budget_repository.dart';
import '../../../fakes/in_memory_category_repository.dart';
import '../../../fakes/in_memory_transaction_repository.dart';
import '../../../helpers/test_data.dart';

class _MockWatchProgress extends Mock implements WatchBudgetProgress {}

void main() {
  late InMemoryCategoryRepository categories;
  late InMemoryBudgetRepository budgets;
  late InMemoryTransactionRepository transactions;

  setUp(() {
    categories = InMemoryCategoryRepository();
    budgets = InMemoryBudgetRepository();
    transactions = InMemoryTransactionRepository();
  });

  BudgetsCubit build({WatchBudgetProgress? watchProgress}) => BudgetsCubit(
    watchProgress ?? WatchBudgetProgress(budgets, categories, transactions),
    SetBudget(budgets, categories),
    CopyBudgetsFromPreviousMonth(budgets, SetBudget(budgets, categories)),
    budgets,
    categories,
  );

  Future<BudgetsState> settled(BudgetsCubit cubit) async {
    await pumpEventQueue();
    return cubit.state;
  }

  test('starts loading', () {
    expect(build().state, const BudgetsState.loading());
  });

  test('no budgets is empty, offering the expense categories', () async {
    await categories.save(aCategory(name: 'Rent'));
    await categories.save(
      aCategory(name: 'Salary', type: TransactionType.income),
    );
    final cubit = build()..watchMonth(march2026);

    final state = await settled(cubit) as BudgetsEmpty;

    expect(state.unbudgetedCategories.map((c) => c.name), ['Rent']);
    await cubit.close();
  });

  test('setting a limit moves from empty to loaded', () async {
    final rent = await categories.save(aCategory(name: 'Rent'));
    await categories.save(aCategory(name: 'Dining'));
    final cubit = build()..watchMonth(march2026);
    await settled(cubit);

    expect(await cubit.setLimit(rent, const Money(90000)), isNull);

    final state = await settled(cubit) as BudgetsLoaded;
    expect(state.progress.single.category.name, 'Rent');
    expect(state.unbudgetedCategories.map((c) => c.name), ['Dining']);
    await cubit.close();
  });

  test('the domain rejects a zero limit and the message comes back', () async {
    final rent = await categories.save(aCategory(name: 'Rent'));
    final cubit = build()..watchMonth(march2026);

    expect(
      await cubit.setLimit(rent, Money.zero),
      'Limit must be greater than zero.',
    );
    expect(await settled(cubit), isA<BudgetsEmpty>());
    await cubit.close();
  });

  test('remove deletes only the shown month', () async {
    final rent = await categories.save(aCategory(name: 'Rent'));
    await budgets.upsert(aBudget(categoryId: rent));
    await budgets.upsert(aBudget(categoryId: rent, month: march2026.next()));
    final cubit = build()..watchMonth(march2026);

    expect(await cubit.remove(rent), isNull);

    expect(await settled(cubit), isA<BudgetsEmpty>());
    expect(await budgets.watchForMonth(march2026.next()).first, hasLength(1));
    await cubit.close();
  });

  group('copy from previous month', () {
    test('copies and reports the count', () async {
      final rent = await categories.save(aCategory(name: 'Rent'));
      await budgets.upsert(
        aBudget(categoryId: rent, month: march2026.previous()),
      );
      final cubit = build()..watchMonth(march2026);

      expect(await cubit.copyFromPreviousMonth(), contains('Copied 1 budget'));
      expect(await settled(cubit), isA<BudgetsLoaded>());
      await cubit.close();
    });

    test('mentions budgets that could not be copied', () async {
      final gym = await categories.save(aCategory(name: 'Gym'));
      await budgets.upsert(
        aBudget(categoryId: gym, month: march2026.previous()),
      );
      await categories.archive(gym);
      final cubit = build()..watchMonth(march2026);

      expect(await cubit.copyFromPreviousMonth(), contains('skipped 1'));
      await cubit.close();
    });

    test('says so when there is nothing to copy', () async {
      final cubit = build()..watchMonth(march2026);

      expect(
        await cubit.copyFromPreviousMonth(),
        'Last month has no budgets to copy',
      );
      await cubit.close();
    });
  });

  group('with a mocked progress stream', () {
    late _MockWatchProgress watchProgress;

    setUp(() {
      watchProgress = _MockWatchProgress();
      when(() => watchProgress(any())).thenAnswer((_) => Stream.value([]));
    });

    setUpAll(() => registerFallbackValue(march2026));

    blocTest<BudgetsCubit, BudgetsState>(
      'a storage failure becomes the failure state',
      setUp: () => when(() => watchProgress(march2026)).thenAnswer(
        (_) => Stream.error(const StorageException('Disk is full.')),
      ),
      build: () => build(watchProgress: watchProgress),
      act: (cubit) => cubit.watchMonth(march2026),
      expect: () => [const BudgetsState.failure('Disk is full.')],
    );

    blocTest<BudgetsCubit, BudgetsState>(
      'asking for the month already shown does not reload',
      build: () => build(watchProgress: watchProgress),
      act: (cubit) => cubit
        ..watchMonth(march2026)
        ..watchMonth(march2026),
      verify: (_) => verify(() => watchProgress(march2026)).called(1),
    );

    blocTest<BudgetsCubit, BudgetsState>(
      'switching month loads the new month',
      build: () => build(watchProgress: watchProgress),
      act: (cubit) => cubit
        ..watchMonth(march2026)
        ..watchMonth(march2026.next()),
      verify: (_) => verify(() => watchProgress(march2026.next())).called(1),
    );
  });
}
