import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:personal_finance_management/features/budgets/data/repositories/isar_budget_category_usage.dart';
import 'package:personal_finance_management/features/budgets/data/repositories/isar_budget_repository.dart';
import 'package:personal_finance_management/features/budgets/domain/repositories/budget_repository.dart';
import 'package:personal_finance_management/features/categories/data/repositories/isar_category_repository.dart';
import 'package:personal_finance_management/features/transactions/data/repositories/isar_transaction_category_usage.dart';
import 'package:personal_finance_management/features/transactions/data/repositories/isar_transaction_repository.dart';
import 'package:personal_finance_management/features/transactions/domain/repositories/transaction_repository.dart';

import '../contracts/budget_repository_contract.dart';
import '../contracts/category_repository_contract.dart';
import '../contracts/category_usage_checker_contract.dart';
import '../contracts/transaction_repository_contract.dart';
import '../fakes/in_memory_budget_repository.dart';
import '../fakes/in_memory_category_repository.dart';
import '../fakes/in_memory_transaction_repository.dart';
import '../helpers/isar_test_database.dart';
import '../helpers/test_data.dart';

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

  group('CategoryUsageChecker', () {
    AddCategoryUse transactionUse(TransactionRepository repository) =>
        (categoryId, month) async {
          final id = await repository.save(
            aTransaction(
              categoryId: categoryId,
              transactionDate: month.range.start,
            ),
          );
          return () => repository.delete(id);
        };

    AddCategoryUse budgetUse(BudgetRepository repository) =>
        (categoryId, month) async {
          await repository.upsert(
            aBudget(categoryId: categoryId, month: month),
          );
          return () => repository.delete(categoryId: categoryId, month: month);
        };

    group('transactions, Isar', () {
      categoryUsageCheckerContract(
        create: () async {
          isar = await openTestIsar();
          return (
            checker: IsarTransactionCategoryUsage(isar),
            addUse: transactionUse(IsarTransactionRepository(isar)),
          );
        },
        dispose: closeIsar,
      );
    });
    group('transactions, in memory', () {
      categoryUsageCheckerContract(
        create: () async {
          final repository = InMemoryTransactionRepository();
          return (
            checker: repository.categoryUsage,
            addUse: transactionUse(repository),
          );
        },
      );
    });
    group('budgets, Isar', () {
      categoryUsageCheckerContract(
        create: () async {
          isar = await openTestIsar();
          return (
            checker: IsarBudgetCategoryUsage(isar),
            addUse: budgetUse(IsarBudgetRepository(isar)),
          );
        },
        dispose: closeIsar,
      );
    });
    group('budgets, in memory', () {
      categoryUsageCheckerContract(
        create: () async {
          final repository = InMemoryBudgetRepository();
          return (
            checker: repository.categoryUsage,
            addUse: budgetUse(repository),
          );
        },
      );
    });
  });
}
