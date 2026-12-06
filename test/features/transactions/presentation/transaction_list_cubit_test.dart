import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/year_month.dart';
import 'package:personal_finance_management/features/transactions/presentation/cubit/transaction_list_cubit.dart';
import 'package:personal_finance_management/features/transactions/presentation/cubit/transaction_list_state.dart';

import '../../../fakes/in_memory_category_repository.dart';
import '../../../fakes/in_memory_transaction_repository.dart';
import '../../../helpers/test_data.dart';

void main() {
  const march = YearMonth(year: 2026, month: 3);
  late InMemoryTransactionRepository transactions;
  late InMemoryCategoryRepository categories;
  late TransactionListCubit cubit;

  setUp(() async {
    transactions = InMemoryTransactionRepository();
    categories = InMemoryCategoryRepository();
    cubit = TransactionListCubit(transactions, transactions, categories);
  });

  tearDown(() => cubit.close());

  Future<TransactionListLoaded> loadedState() async {
    await pumpEventQueue();
    return cubit.state as TransactionListLoaded;
  }

  test('groups the month by day, newest first, with categories', () async {
    final groceries = await categories.save(aCategory(name: 'Groceries'));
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

    cubit.watchMonth(march);
    final state = await loadedState();

    expect(state.days.map((d) => (d.day.day, d.items.length)), [
      (9, 2),
      (2, 1),
    ]);
    expect(state.days.first.items.first.category?.name, 'Groceries');
    expect(state.totals.expense, const Money(3000));
  });

  test('delete then restore brings the transaction back', () async {
    final id = await transactions.save(aTransaction());
    final transaction = (await transactions.getById(id))!;
    cubit.watchMonth(march);

    expect(await cubit.delete(transaction), isNull);
    expect((await loadedState()).days, isEmpty);

    expect(await cubit.restore(transaction), isNull);
    expect(
      (await loadedState()).days.single.items.single.transaction,
      transaction,
    );
  });

  test('switching month replaces the stream', () async {
    await transactions.save(
      aTransaction(transactionDate: DateTime(2026, 4, 1)),
    );

    cubit.watchMonth(march);
    expect((await loadedState()).days, isEmpty);
    cubit.watchMonth(march.next());
    expect((await loadedState()).days, hasLength(1));
  });
}
