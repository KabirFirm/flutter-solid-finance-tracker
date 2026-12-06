import 'package:get_it/get_it.dart';
import 'package:personal_finance_management/features/budgets/domain/repositories/budget_repository.dart';
import 'package:personal_finance_management/features/categories/domain/repositories/category_repository.dart';
import 'package:personal_finance_management/features/categories/domain/repositories/category_usage_checker.dart';
import 'package:personal_finance_management/features/transactions/domain/repositories/transaction_repository.dart';

import '../fakes/in_memory_budget_repository.dart';
import '../fakes/in_memory_category_repository.dart';
import '../fakes/in_memory_transaction_repository.dart';

/// The in-memory repositories registered by [registerInMemoryStorage].
typedef InMemoryStorage = ({
  InMemoryTransactionRepository transactions,
  InMemoryCategoryRepository categories,
  InMemoryBudgetRepository budgets,
});

/// Stage 3 with test doubles: the in-memory counterpart of
/// `registerIsarStorage`. Call `registerApplication` afterwards.
///
/// The usage checkers default to in-memory ones that answer from these
/// fakes, like the Isar checkers answer from the database.
InMemoryStorage registerInMemoryStorage(
  GetIt sl, {
  List<CategoryUsageChecker>? usageCheckers,
}) {
  final storage = (
    transactions: InMemoryTransactionRepository(),
    categories: InMemoryCategoryRepository(),
    budgets: InMemoryBudgetRepository(),
  );
  sl
    ..registerSingleton<TransactionRepository>(storage.transactions)
    ..registerSingleton<CategoryRepository>(storage.categories)
    ..registerSingleton<BudgetRepository>(storage.budgets)
    ..registerSingleton<List<CategoryUsageChecker>>(
      usageCheckers ??
          [storage.transactions.categoryUsage, storage.budgets.categoryUsage],
    );
  return storage;
}
