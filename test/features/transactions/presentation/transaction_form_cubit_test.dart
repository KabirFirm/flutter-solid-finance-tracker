import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/features/transactions/domain/rules/category_matches_type_rule.dart';
import 'package:personal_finance_management/features/transactions/domain/rules/not_in_future_rule.dart';
import 'package:personal_finance_management/features/transactions/domain/rules/positive_amount_rule.dart';
import 'package:personal_finance_management/features/transactions/domain/usecases/save_transaction.dart';
import 'package:personal_finance_management/features/transactions/presentation/cubit/transaction_form_cubit.dart';
import 'package:personal_finance_management/features/transactions/presentation/cubit/transaction_form_state.dart';

import '../../../fakes/in_memory_category_repository.dart';
import '../../../fakes/in_memory_transaction_repository.dart';
import '../../../helpers/fixed_clock.dart';
import '../../../helpers/test_data.dart';

void main() {
  final clock = FixedClock(DateTime(2026, 3, 15, 10));
  late InMemoryTransactionRepository transactions;
  late InMemoryCategoryRepository categories;
  late int groceries;
  late int salary;
  late int archived;

  TransactionFormCubit buildCubit() => TransactionFormCubit(
    SaveTransaction(transactions, [
      const PositiveAmountRule(),
      NotInFutureRule(clock),
      CategoryMatchesTypeRule(categories),
    ]),
    transactions,
    categories,
    clock,
  );

  setUp(() async {
    transactions = InMemoryTransactionRepository();
    categories = InMemoryCategoryRepository();
    groceries = await categories.save(aCategory(name: 'Groceries'));
    salary = await categories.save(
      aCategory(name: 'Salary', type: TransactionType.income),
    );
    archived = await categories.save(aCategory(name: 'Old', isArchived: true));
  });

  test('starts on today with nothing filled in', () {
    final state = buildCubit().state;

    expect(state.date, DateTime(2026, 3, 15));
    expect(state.status, TransactionFormStatus.loading);
  });

  blocTest<TransactionFormCubit, TransactionFormState>(
    'load for a new transaction offers only active categories',
    build: buildCubit,
    act: (cubit) => cubit.load(),
    verify: (cubit) {
      expect(cubit.state.status, TransactionFormStatus.editing);
      expect(cubit.state.categoriesForType.map((c) => c.id), [groceries]);
      expect(
        cubit.state.categories.map((c) => c.id),
        isNot(contains(archived)),
      );
    },
  );

  blocTest<TransactionFormCubit, TransactionFormState>(
    'load for an edit fills the form, keeping an archived category in use',
    build: buildCubit,
    setUp: () => transactions.save(
      aTransaction(id: 5, amountMinor: 1250, categoryId: archived, note: 'Tea'),
    ),
    act: (cubit) => cubit.load(id: 5),
    verify: (cubit) {
      final state = cubit.state;
      expect(state.isEditing, isTrue);
      expect(state.amountText, '12.50');
      expect(state.note, 'Tea');
      expect(state.categoriesForType.map((c) => c.id), contains(archived));
    },
  );

  blocTest<TransactionFormCubit, TransactionFormState>(
    'load for an unknown id reports not found',
    build: buildCubit,
    act: (cubit) => cubit.load(id: 404),
    verify: (cubit) =>
        expect(cubit.state.status, TransactionFormStatus.notFound),
  );

  blocTest<TransactionFormCubit, TransactionFormState>(
    'changing type clears the chosen category',
    build: buildCubit,
    act: (cubit) async {
      await cubit.load();
      cubit
        ..categoryChanged(groceries)
        ..typeChanged(TransactionType.income);
    },
    verify: (cubit) {
      expect(cubit.state.categoryId, isNull);
      expect(cubit.state.categoriesForType.map((c) => c.id), [salary]);
    },
  );

  blocTest<TransactionFormCubit, TransactionFormState>(
    'an unreadable amount is flagged and nothing is saved',
    build: buildCubit,
    act: (cubit) async {
      await cubit.load();
      cubit.amountChanged('12.345');
      await cubit.submit();
    },
    verify: (cubit) async {
      expect(cubit.state.amountError, isNotNull);
      expect(await transactions.getById(1), isNull);
    },
  );

  blocTest<TransactionFormCubit, TransactionFormState>(
    'a broken business rule is shown as an error',
    build: buildCubit,
    act: (cubit) async {
      await cubit.load();
      cubit
        ..amountChanged('0')
        ..categoryChanged(groceries);
      await cubit.submit();
    },
    verify: (cubit) {
      expect(cubit.state.status, TransactionFormStatus.editing);
      expect(cubit.state.errorMessage, 'Amount must be greater than zero.');
    },
  );

  blocTest<TransactionFormCubit, TransactionFormState>(
    'a valid form is saved',
    build: buildCubit,
    act: (cubit) async {
      await cubit.load();
      cubit
        ..amountChanged('42,10')
        ..categoryChanged(groceries)
        ..noteChanged('Weekly shop');
      await cubit.submit();
    },
    verify: (cubit) async {
      expect(cubit.state.status, TransactionFormStatus.saved);
      final saved = (await transactions.getById(1))!;
      expect(saved.amount, const Money(4210));
      expect(saved.note, 'Weekly shop');
    },
  );
}
