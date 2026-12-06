import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:personal_finance_management/core/data/storage_guard.dart';
import 'package:personal_finance_management/core/domain/app_exception.dart';
import 'package:personal_finance_management/features/budgets/data/repositories/isar_budget_category_usage.dart';
import 'package:personal_finance_management/features/budgets/data/repositories/isar_budget_repository.dart';
import 'package:personal_finance_management/features/categories/data/repositories/isar_category_repository.dart';
import 'package:personal_finance_management/features/transactions/data/repositories/isar_transaction_category_usage.dart';
import 'package:personal_finance_management/features/transactions/data/repositories/isar_transaction_repository.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_filter.dart';

import '../helpers/isar_test_database.dart';
import '../helpers/test_data.dart';

/// Every Isar failure must reach the domain as a [StorageException], never
/// as an Isar type. A closed database makes every Isar call fail.
void main() {
  final isStorageFailure = throwsA(isA<StorageException>());
  late Isar isar;

  setUp(() async {
    isar = await openTestIsar();
    await isar.close(deleteFromDisk: true);
  });

  test('transaction repository: every operation', () async {
    final repository = IsarTransactionRepository(isar);

    await expectLater(repository.getById(1), isStorageFailure);
    await expectLater(repository.save(aTransaction()), isStorageFailure);
    await expectLater(repository.delete(1), isStorageFailure);
    await expectLater(
      repository.watch(TransactionFilter.month(march2026)),
      emitsError(isA<StorageException>()),
    );
  });

  test('category repository: every operation', () async {
    final repository = IsarCategoryRepository(isar);

    await expectLater(repository.getById(1), isStorageFailure);
    await expectLater(repository.save(aCategory()), isStorageFailure);
    await expectLater(repository.archive(1), isStorageFailure);
    await expectLater(repository.delete(1), isStorageFailure);
    await expectLater(
      repository.watchAll(),
      emitsError(isA<StorageException>()),
    );
  });

  test('budget repository: every operation', () async {
    final repository = IsarBudgetRepository(isar);

    await expectLater(repository.upsert(aBudget()), isStorageFailure);
    await expectLater(
      repository.delete(categoryId: 1, month: march2026),
      isStorageFailure,
    );
    await expectLater(
      repository.watchForMonth(march2026),
      emitsError(isA<StorageException>()),
    );
  });

  test('category usage checkers', () async {
    await expectLater(
      IsarTransactionCategoryUsage(isar).isCategoryInUse(1),
      isStorageFailure,
    );
    await expectLater(
      IsarBudgetCategoryUsage(isar).isCategoryInUse(1),
      isStorageFailure,
    );
  });

  group('the guards', () {
    test('keep the Isar error as the cause', () async {
      final error = await guardStorage<void>(() => isar.writeTxn(() async {}))
          .then<Object?>((_) => null, onError: (Object e) => e);

      expect(
        error,
        isA<StorageException>()
            .having((e) => e.message, 'message', storageFailureMessage)
            .having((e) => e.cause, 'cause', isA<IsarError>()),
      );
    });

    test('let errors that are not from Isar through unchanged', () async {
      await expectLater(
        guardStorage<void>(() async => throw StateError('bug')),
        throwsA(isA<StateError>()),
      );
      await expectLater(
        guardStorageStream<int>(() => Stream.error(StateError('bug'))),
        emitsError(isA<StateError>()),
      );
    });
  });
}
