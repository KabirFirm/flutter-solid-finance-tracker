import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:personal_finance_management/core/domain/app_exception.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/categorized_transaction.dart';
import 'package:personal_finance_management/features/transactions/presentation/cubit/transaction_details_cubit.dart';
import 'package:personal_finance_management/features/transactions/presentation/cubit/transaction_details_state.dart';

import '../../../fakes/in_memory_category_repository.dart';
import '../../../fakes/in_memory_transaction_repository.dart';
import '../../../helpers/mocks.dart';
import '../../../helpers/test_data.dart';

void main() {
  setUpAll(() => registerFallbackValue(aTransaction()));

  late InMemoryTransactionRepository transactions;
  late InMemoryCategoryRepository categories;
  late int groceries;
  late int id;

  setUp(() async {
    transactions = InMemoryTransactionRepository();
    categories = InMemoryCategoryRepository();
    groceries = await categories.save(aCategory(name: 'Groceries'));
    id = await transactions.save(aTransaction(categoryId: groceries));
  });

  TransactionDetailsCubit build() =>
      TransactionDetailsCubit(transactions, transactions, categories);

  test('starts loading', () {
    expect(build().state, const TransactionDetailsState.loading());
  });

  blocTest<TransactionDetailsCubit, TransactionDetailsState>(
    'loads the transaction with its category',
    build: build,
    act: (cubit) => cubit.load(id),
    expect: () => [
      isA<TransactionDetailsLoaded>()
          .having((s) => s.item.transaction.id, 'id', id)
          .having((s) => s.item.category?.name, 'category', 'Groceries'),
    ],
  );

  blocTest<TransactionDetailsCubit, TransactionDetailsState>(
    'a missing transaction is not found',
    build: build,
    act: (cubit) => cubit.load(999),
    expect: () => [const TransactionDetailsState.notFound()],
  );

  blocTest<TransactionDetailsCubit, TransactionDetailsState>(
    'a storage failure becomes the failure state',
    build: () {
      final reader = MockTransactionReader();
      when(() => reader.getById(any()))
          .thenThrow(const StorageException('Disk is full.'));
      return TransactionDetailsCubit(reader, transactions, categories);
    },
    act: (cubit) => cubit.load(1),
    expect: () => [const TransactionDetailsState.failure('Disk is full.')],
  );

  blocTest<TransactionDetailsCubit, TransactionDetailsState>(
    'reloading after an edit shows the new values',
    build: build,
    act: (cubit) async {
      await cubit.load(id);
      final current = (await transactions.getById(id))!;
      await transactions.save(current.copyWith(title: 'Edited'));
      await cubit.load(id);
    },
    skip: 1,
    expect: () => [
      isA<TransactionDetailsLoaded>().having(
        (s) => s.item.transaction.title,
        'title',
        'Edited',
      ),
    ],
  );

  test('delete removes it and emits deleted; restore puts it back', () async {
    final cubit = build();
    await cubit.load(id);
    final original = (cubit.state as TransactionDetailsLoaded).item.transaction;

    expect(await cubit.delete(), isNull);
    expect(cubit.state, TransactionDetailsState.deleted(original));
    expect(await transactions.getById(id), isNull);

    await cubit.close();
    expect(await cubit.restore(original), isNull);
    expect(await transactions.getById(id), original);
  });

  test('delete before loading does nothing', () async {
    expect(await build().delete(), isNull);
    expect(await transactions.getById(id), isNotNull);
  });

  test('a failed delete returns the message and stays loaded', () async {
    final writer = MockTransactionWriter();
    when(() => writer.delete(any()))
        .thenThrow(const StorageException('Disk is full.'));
    final cubit = TransactionDetailsCubit(transactions, writer, categories);
    await cubit.load(id);

    expect(await cubit.delete(), 'Disk is full.');
    expect(cubit.state, isA<TransactionDetailsLoaded>());
  });

  test('a failed undo returns the message', () async {
    final writer = MockTransactionWriter();
    when(() => writer.save(any()))
        .thenThrow(const StorageException('Disk is full.'));
    final cubit = TransactionDetailsCubit(transactions, writer, categories);

    expect(await cubit.restore(aTransaction(id: 1)), 'Disk is full.');
  });

  test('the category is null when it is missing', () async {
    final orphan = await transactions.save(aTransaction(categoryId: 77));
    final cubit = build();
    await cubit.load(orphan);

    expect(
      cubit.state,
      isA<TransactionDetailsLoaded>().having(
        (s) => s.item,
        'item',
        isA<CategorizedTransaction>().having((i) => i.category, 'cat', null),
      ),
    );
  });
}
