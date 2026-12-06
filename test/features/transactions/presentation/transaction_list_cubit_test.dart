import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:personal_finance_management/core/domain/app_exception.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_filter.dart';
import 'package:personal_finance_management/features/transactions/presentation/cubit/transaction_list_cubit.dart';
import 'package:personal_finance_management/features/transactions/presentation/cubit/transaction_list_state.dart';

import '../../../fakes/in_memory_category_repository.dart';
import '../../../fakes/in_memory_transaction_repository.dart';
import '../../../helpers/mocks.dart';
import '../../../helpers/test_data.dart';

void main() {
  setUpAll(() {
    registerFallbackValue(TransactionFilter.month(march2026));
    registerFallbackValue(aTransaction());
  });

  group('with in-memory storage', () {
    late InMemoryTransactionRepository transactions;
    late InMemoryCategoryRepository categories;
    late TransactionListCubit cubit;
    late int groceries;
    late int salary;

    setUp(() async {
      transactions = InMemoryTransactionRepository();
      categories = InMemoryCategoryRepository();
      groceries = await categories.save(aCategory(name: 'Groceries'));
      salary = await categories.save(
        aCategory(name: 'Salary', type: TransactionType.income),
      );
      cubit = TransactionListCubit(transactions, transactions, categories);
    });

    tearDown(() => cubit.close());

    Future<TransactionListView> viewAfterSettling() async {
      await pumpEventQueue();
      return cubit.state.view;
    }

    test('starts loading, with no filters', () {
      expect(cubit.state.view, const TransactionListView.loading());
      expect(cubit.state.hasActiveFilter, isFalse);
    });

    test('an empty month is empty, not filtered', () async {
      cubit.watchMonth(march2026);

      expect(
        await viewAfterSettling(),
        const TransactionListView.empty(filtered: false),
      );
    });

    test('groups the month by day, newest first, with categories', () async {
      await transactions.save(
        aTransaction(
          transactionDate: DateTime(2026, 3, 2, 9),
          categoryId: groceries,
        ),
      );
      await transactions.save(
        aTransaction(
          transactionDate: DateTime(2026, 3, 9, 8),
          categoryId: groceries,
        ),
      );
      await transactions.save(
        aTransaction(
          transactionDate: DateTime(2026, 3, 9, 18),
          categoryId: groceries,
        ),
      );

      cubit.watchMonth(march2026);
      final view = await viewAfterSettling() as TransactionListLoaded;

      expect(view.days.map((d) => (d.day.day, d.items.length)), [
        (9, 2),
        (2, 1),
      ]);
      expect(view.days.first.items.first.category?.name, 'Groceries');
      expect(view.totals.expense, const Money(3000));
    });

    test('shows new transactions as they are saved', () async {
      cubit.watchMonth(march2026);
      await viewAfterSettling();

      await transactions.save(aTransaction(categoryId: groceries));

      expect(await viewAfterSettling(), isA<TransactionListLoaded>());
    });

    group('filtering', () {
      setUp(() async {
        await transactions.save(
          aTransaction(type: TransactionType.income, categoryId: salary),
        );
        await transactions.save(aTransaction(categoryId: groceries));
        cubit.watchMonth(march2026);
        await pumpEventQueue();
      });

      List<int> shownCategoryIds() => [
        for (final day in (cubit.state.view as TransactionListLoaded).days)
          for (final item in day.items) item.transaction.categoryId,
      ];

      test('by type', () async {
        cubit.filterByType(TransactionType.income);
        await pumpEventQueue();

        expect(cubit.state.type, TransactionType.income);
        expect(shownCategoryIds(), [salary]);
      });

      test('by category', () async {
        cubit.filterByCategory(groceries);
        await pumpEventQueue();

        expect(shownCategoryIds(), [groceries]);
      });

      test('choosing the other type clears a mismatched category', () async {
        cubit
          ..filterByCategory(groceries)
          ..filterByType(TransactionType.income);
        await pumpEventQueue();

        expect(cubit.state.categoryId, isNull);
        expect(shownCategoryIds(), [salary]);
      });

      test('offers only categories of the chosen type', () {
        cubit.filterByType(TransactionType.expense);

        expect(cubit.state.filterableCategories.map((c) => c.id), [groceries]);
      });

      test('no match gives a filtered empty view', () async {
        final unused = await categories.save(aCategory(name: 'Travel'));
        cubit.filterByCategory(unused);

        expect(
          await viewAfterSettling(),
          const TransactionListView.empty(filtered: true),
        );
      });

      test('by search text', () async {
        await transactions.save(
          aTransaction(title: 'Cinema tickets', categoryId: groceries),
        );
        cubit.search('cinema');
        await pumpEventQueue();

        final view = cubit.state.view as TransactionListLoaded;
        expect(
          view.days.single.items.single.transaction.title,
          'Cinema tickets',
        );
        expect(cubit.state.hasActiveFilter, isTrue);
      });

      test('a search with no match gives a filtered empty view', () async {
        cubit.search('zzz');

        expect(
          await viewAfterSettling(),
          const TransactionListView.empty(filtered: true),
        );
      });

      test('clearFilters also clears the search', () async {
        cubit
          ..search('zzz')
          ..clearFilters();
        await pumpEventQueue();

        expect(cubit.state.search, '');
        expect(shownCategoryIds(), hasLength(2));
      });

      test('clearFilters shows everything again', () async {
        cubit
          ..filterByType(TransactionType.income)
          ..clearFilters();
        await pumpEventQueue();

        expect(cubit.state.hasActiveFilter, isFalse);
        expect(shownCategoryIds(), hasLength(2));
      });
    });

    test('delete then restore brings the transaction back', () async {
      final id = await transactions.save(aTransaction(categoryId: groceries));
      final transaction = (await transactions.getById(id))!;
      cubit.watchMonth(march2026);

      expect(await cubit.delete(transaction), isNull);
      expect(await viewAfterSettling(), isA<TransactionListEmpty>());

      expect(await cubit.restore(transaction), isNull);
      final view = await viewAfterSettling() as TransactionListLoaded;
      expect(view.days.single.items.single.transaction, transaction);
    });
  });

  group('with mocks', () {
    late MockTransactionReader reader;
    late MockTransactionWriter writer;
    late MockCategoryReader categories;

    setUp(() {
      reader = MockTransactionReader();
      writer = MockTransactionWriter();
      categories = MockCategoryReader();
      when(() => categories.watchAll(includeArchived: true))
          .thenAnswer((_) => Stream.value([aCategory(id: 1)]));
      when(() => reader.watch(any()))
          .thenAnswer((_) => Stream.value([aTransaction(id: 1)]));
    });

    TransactionListCubit build() =>
        TransactionListCubit(reader, writer, categories);

    blocTest<TransactionListCubit, TransactionListState>(
      'a storage failure becomes a failure view',
      setUp: () => when(() => reader.watch(any())).thenAnswer(
        (_) => Stream.error(const StorageException('Disk is full.')),
      ),
      build: build,
      act: (cubit) => cubit.watchMonth(march2026),
      verify: (cubit) => expect(
        cubit.state.view,
        const TransactionListView.failure('Disk is full.'),
      ),
    );

    blocTest<TransactionListCubit, TransactionListState>(
      'an unexpected error shows a generic message, not the error',
      setUp: () =>
          when(() => reader.watch(any()))
              .thenAnswer((_) => Stream.error(StateError('bug'))),
      build: build,
      act: (cubit) => cubit.watchMonth(march2026),
      verify: (cubit) => expect(
        cubit.state.view,
        const TransactionListView.failure(
          'Something went wrong. Please try again.',
        ),
      ),
    );

    blocTest<TransactionListCubit, TransactionListState>(
      'asking for what is already shown queries nothing again',
      build: build,
      act: (cubit) => cubit
        ..watchMonth(march2026)
        ..watchMonth(march2026)
        ..filterByType(null)
        ..filterByCategory(null),
      verify: (_) {
        verify(() => reader.watch(any())).called(1);
        verify(() => categories.watchAll(includeArchived: true)).called(1);
      },
    );

    blocTest<TransactionListCubit, TransactionListState>(
      'spaces around the search text do not start a new query',
      build: build,
      act: (cubit) => cubit
        ..watchMonth(march2026)
        ..search('rent')
        ..search('rent ')
        ..search(' rent')
        ..search('   '),
      verify: (_) => verify(() => reader.watch(any())).called(3),
    );

    blocTest<TransactionListCubit, TransactionListState>(
      'changing month or filter replaces only the transaction query',
      build: build,
      act: (cubit) => cubit
        ..watchMonth(march2026)
        ..watchMonth(march2026.next())
        ..filterByType(TransactionType.expense),
      verify: (_) {
        verify(() => reader.watch(any())).called(3);
        verify(() => categories.watchAll(includeArchived: true)).called(1);
      },
    );

    blocTest<TransactionListCubit, TransactionListState>(
      'identical stream updates do not emit duplicate states',
      setUp: () => when(() => reader.watch(any())).thenAnswer(
        (_) => Stream.fromIterable([
          [aTransaction(id: 1)],
          [aTransaction(id: 1)],
        ]),
      ),
      build: build,
      act: (cubit) => cubit.watchMonth(march2026),
      expect: () => [
        isA<TransactionListState>().having(
          (s) => s.view,
          'view',
          isA<TransactionListLoading>(),
        ),
        isA<TransactionListState>().having(
          (s) => s.view,
          'view',
          isA<TransactionListLoaded>(),
        ),
      ],
    );

    test('a failed delete returns the message', () async {
      when(() => writer.delete(1))
          .thenThrow(const StorageException('Disk is full.'));
      final cubit = build();

      expect(await cubit.delete(aTransaction(id: 1)), 'Disk is full.');
      await cubit.close();
    });
  });
}
