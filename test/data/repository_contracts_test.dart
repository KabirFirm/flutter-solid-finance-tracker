import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:personal_finance_management/features/budgets/data/repositories/isar_budget_repository.dart';
import 'package:personal_finance_management/features/categories/data/repositories/isar_category_repository.dart';
import 'package:personal_finance_management/features/transactions/data/repositories/isar_transaction_repository.dart';

import '../contracts/budget_repository_contract.dart';
import '../contracts/category_repository_contract.dart';
import '../contracts/transaction_repository_contract.dart';
import '../fakes/in_memory_budget_repository.dart';
import '../fakes/in_memory_category_repository.dart';
import '../fakes/in_memory_transaction_repository.dart';
import '../helpers/isar_test_database.dart';

/// Runs each repository contract against the real Isar implementation and
/// the in-memory fake used by the other tests.
void main() {
  late Isar isar;
  Future<void> closeIsar() => closeTestIsar(isar);

  group('TransactionRepository', () {
    group('Isar', () {
      transactionRepositoryContract(
        create: () async =>
            IsarTransactionRepository(isar = await openTestIsar()),
        dispose: closeIsar,
      );
    });
    group('in memory', () {
      transactionRepositoryContract(
        create: () async => InMemoryTransactionRepository(),
      );
    });
  });

  group('CategoryRepository', () {
    group('Isar', () {
      categoryRepositoryContract(
        create: () async => IsarCategoryRepository(isar = await openTestIsar()),
        dispose: closeIsar,
      );
    });
    group('in memory', () {
      categoryRepositoryContract(
        create: () async => InMemoryCategoryRepository(),
      );
    });
  });

  group('BudgetRepository', () {
    group('Isar', () {
      budgetRepositoryContract(
        create: () async => IsarBudgetRepository(isar = await openTestIsar()),
        dispose: closeIsar,
      );
    });
    group('in memory', () {
      budgetRepositoryContract(create: () async => InMemoryBudgetRepository());
    });
  });
}
