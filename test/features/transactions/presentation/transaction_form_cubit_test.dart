import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/features/transactions/domain/usecases/save_transaction.dart';
import 'package:personal_finance_management/features/transactions/domain/validation/transaction_fields.dart';
import 'package:personal_finance_management/features/transactions/domain/validation/transaction_rules.dart';
import 'package:personal_finance_management/features/transactions/domain/validation/transaction_validator.dart';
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
    SaveTransaction(
      transactions,
      transactions,
      TransactionValidator([
        const TitleRule(),
        const PositiveAmountRule(),
        NotInFutureRule(clock),
        CategoryMatchesTypeRule(categories),
      ]),
      clock,
    ),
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

    expect(state.transactionDate, DateTime(2026, 3, 15));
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
      aTransaction(
        id: 5,
        title: 'Tea',
        amountMinor: 1250,
        categoryId: archived,
        description: 'Green',
      ),
    ),
    act: (cubit) => cubit.load(id: 5),
    verify: (cubit) {
      final state = cubit.state;
      expect(state.isEditing, isTrue);
      expect(state.title, 'Tea');
      expect(state.amountText, '12.50');
      expect(state.description, 'Green');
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
    'unreadable input is flagged per field and nothing is saved',
    build: buildCubit,
    act: (cubit) async {
      await cubit.load();
      cubit.amountChanged('12.345');
      await cubit.submit();
    },
    verify: (cubit) async {
      expect(cubit.state.errorFor(TransactionFields.amount), isNotNull);
      expect(cubit.state.errorFor(TransactionFields.category), isNotNull);
      expect(await transactions.getById(1), isNull);
    },
  );

  blocTest<TransactionFormCubit, TransactionFormState>(
    'every broken business rule is shown on its field',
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
      expect(cubit.state.errorFor(TransactionFields.title), 'Enter a title.');
      expect(
        cubit.state.errorFor(TransactionFields.amount),
        'Amount must be greater than zero.',
      );
    },
  );

  blocTest<TransactionFormCubit, TransactionFormState>(
    'editing a field clears only its error',
    build: buildCubit,
    act: (cubit) async {
      await cubit.load();
      cubit
        ..amountChanged('0')
        ..categoryChanged(groceries);
      await cubit.submit();
      cubit.titleChanged('Lunch');
    },
    verify: (cubit) {
      expect(cubit.state.errorFor(TransactionFields.title), isNull);
      expect(cubit.state.errorFor(TransactionFields.amount), isNotNull);
    },
  );

  blocTest<TransactionFormCubit, TransactionFormState>(
    'a valid form is saved',
    build: buildCubit,
    act: (cubit) async {
      await cubit.load();
      cubit
        ..titleChanged('Weekly shop')
        ..amountChanged('42,10')
        ..categoryChanged(groceries)
        ..descriptionChanged('Market');
      await cubit.submit();
    },
    verify: (cubit) async {
      expect(cubit.state.status, TransactionFormStatus.saved);
      final saved = (await transactions.getById(1))!;
      expect(saved.title, 'Weekly shop');
      expect(saved.amount, const Money(4210));
      expect(saved.description, 'Market');
      expect(saved.createdAt, clock.value);
    },
  );
}
