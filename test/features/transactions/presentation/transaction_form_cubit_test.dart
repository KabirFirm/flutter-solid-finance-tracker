import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:personal_finance_management/core/domain/app_exception.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_filter.dart';
import 'package:personal_finance_management/features/transactions/domain/usecases/save_transaction.dart';
import 'package:personal_finance_management/features/transactions/domain/validation/transaction_fields.dart';
import 'package:personal_finance_management/features/transactions/domain/validation/transaction_rules.dart';
import 'package:personal_finance_management/features/transactions/domain/validation/transaction_validator.dart';
import 'package:personal_finance_management/features/transactions/presentation/cubit/transaction_form_cubit.dart';
import 'package:personal_finance_management/features/transactions/presentation/cubit/transaction_form_state.dart';

import '../../../fakes/in_memory_category_repository.dart';
import '../../../fakes/in_memory_transaction_repository.dart';
import '../../../helpers/fixed_clock.dart';
import '../../../helpers/mocks.dart';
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

  blocTest<TransactionFormCubit, TransactionFormState>(
    'income is saved as income on the chosen past date',
    build: buildCubit,
    act: (cubit) async {
      await cubit.load();
      cubit
        ..typeChanged(TransactionType.income)
        ..titleChanged('March salary')
        ..amountChanged('3000')
        ..categoryChanged(salary)
        ..dateChanged(DateTime(2026, 3, 1));
      await cubit.submit();
    },
    verify: (cubit) async {
      expect(cubit.state.status, TransactionFormStatus.saved);
      final saved = (await transactions.getById(1))!;
      expect(saved.type, TransactionType.income);
      expect(saved.signedAmount, const Money(300000));
      expect(saved.transactionDate, DateTime(2026, 3, 1));
    },
  );

  blocTest<TransactionFormCubit, TransactionFormState>(
    'a future date is rejected on the date field; changing it clears the error',
    build: buildCubit,
    act: (cubit) async {
      await cubit.load();
      cubit
        ..titleChanged('Rent')
        ..amountChanged('10')
        ..categoryChanged(groceries)
        ..dateChanged(DateTime(2026, 3, 16));
      await cubit.submit();
      expect(
        cubit.state.fieldErrors[TransactionFields.transactionDate],
        isNotNull,
      );
      cubit.dateChanged(DateTime(2026, 3, 15));
    },
    verify: (cubit) async {
      expect(cubit.state.fieldErrors, isEmpty);
      expect(
        await transactions.watch(TransactionFilter.month(march2026)).first,
        isEmpty,
      );
    },
  );

  blocTest<TransactionFormCubit, TransactionFormState>(
    'editing updates the same transaction and keeps createdAt',
    build: buildCubit,
    setUp: () => transactions.save(
      aTransaction(
        id: 5,
        categoryId: groceries,
        createdAt: DateTime(2026, 3, 1),
      ),
    ),
    act: (cubit) async {
      await cubit.load(id: 5);
      cubit.titleChanged('Corrected');
      await cubit.submit();
    },
    verify: (cubit) async {
      expect(cubit.state.status, TransactionFormStatus.saved);
      final saved = (await transactions.getById(5))!;
      expect(saved.title, 'Corrected');
      expect(saved.createdAt, DateTime(2026, 3, 1));
      expect(saved.updatedAt, clock.value);
    },
  );

  group('failures', () {
    late MockTransactionWriter writer;
    late MockCategoryReader categoryReader;

    setUpAll(() => registerFallbackValue(aTransaction()));

    setUp(() {
      writer = MockTransactionWriter();
      categoryReader = MockCategoryReader();
      when(() => categoryReader.getById(any()))
          .thenAnswer((_) async => aCategory(id: 1));
      when(() => categoryReader.watchAll(includeArchived: true))
          .thenAnswer((_) => Stream.value([aCategory(id: 1)]));
    });

    TransactionFormCubit buildWith() => TransactionFormCubit(
      SaveTransaction(
        transactions,
        writer,
        TransactionValidator([CategoryMatchesTypeRule(categoryReader)]),
        clock,
      ),
      transactions,
      categoryReader,
      clock,
    );

    blocTest<TransactionFormCubit, TransactionFormState>(
      'a storage failure on save keeps the form open with the message',
      setUp: () =>
          when(() => writer.save(any()))
              .thenThrow(const StorageException('Disk is full.')),
      build: buildWith,
      act: (cubit) async {
        await cubit.load();
        cubit
          ..titleChanged('Rent')
          ..amountChanged('10')
          ..categoryChanged(1);
        await cubit.submit();
      },
      verify: (cubit) {
        expect(cubit.state.status, TransactionFormStatus.editing);
        expect(cubit.state.errorMessage, 'Disk is full.');
      },
    );

    blocTest<TransactionFormCubit, TransactionFormState>(
      'a failure while loading still opens the form, with the message',
      setUp: () =>
          when(() => categoryReader.watchAll(includeArchived: true))
              .thenAnswer((_) => Stream.error(StateError('bug'))),
      build: buildWith,
      act: (cubit) => cubit.load(),
      verify: (cubit) {
        expect(cubit.state.status, TransactionFormStatus.editing);
        expect(cubit.state.errorMessage, isNotNull);
      },
    );

    blocTest<TransactionFormCubit, TransactionFormState>(
      'saving shows the saving status before the result',
      setUp: () => when(() => writer.save(any())).thenAnswer((_) async => 1),
      build: buildWith,
      act: (cubit) async {
        await cubit.load();
        cubit
          ..titleChanged('Rent')
          ..amountChanged('10')
          ..categoryChanged(1);
        await cubit.submit();
      },
      expect: () => containsAllInOrder(<Matcher>[
        isA<TransactionFormState>().having(
          (s) => s.status,
          'status',
          TransactionFormStatus.saving,
        ),
        isA<TransactionFormState>().having(
          (s) => s.status,
          'status',
          TransactionFormStatus.saved,
        ),
      ]),
    );
  });
}
