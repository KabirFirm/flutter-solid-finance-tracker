import 'package:get_it/get_it.dart';
import 'package:isar_community/isar.dart';

import '../../core/domain/clock.dart';
import '../../features/budgets/data/repositories/isar_budget_category_usage.dart';
import '../../features/budgets/data/repositories/isar_budget_repository.dart';
import '../../features/budgets/domain/repositories/budget_repository.dart';
import '../../features/budgets/domain/usecases/watch_budget_progress.dart';
import '../../features/budgets/presentation/cubit/budgets_cubit.dart';
import '../../features/categories/data/category_seeder.dart';
import '../../features/categories/data/repositories/isar_category_repository.dart';
import '../../features/categories/domain/repositories/category_repository.dart';
import '../../features/categories/domain/repositories/category_usage_checker.dart';
import '../../features/categories/domain/usecases/delete_category.dart';
import '../../features/categories/presentation/cubit/categories_cubit.dart';
import '../../features/dashboard/domain/usecases/watch_monthly_report.dart';
import '../../features/dashboard/domain/usecases/watch_monthly_trend.dart';
import '../../features/dashboard/presentation/cubit/dashboard_cubit.dart';
import '../../features/transactions/data/repositories/isar_transaction_category_usage.dart';
import '../../features/transactions/data/repositories/isar_transaction_repository.dart';
import '../../features/transactions/domain/repositories/transaction_repository.dart';
import '../../features/transactions/domain/rules/category_matches_type_rule.dart';
import '../../features/transactions/domain/rules/not_in_future_rule.dart';
import '../../features/transactions/domain/rules/positive_amount_rule.dart';
import '../../features/transactions/domain/usecases/save_transaction.dart';
import '../../features/transactions/presentation/cubit/transaction_form_cubit.dart';
import '../../features/transactions/presentation/cubit/transaction_list_cubit.dart';

/// The composition root: the only place that knows every concrete class.
void configureDependencies(GetIt sl, Isar isar) {
  registerIsarStorage(sl, isar);
  registerApplication(sl);
}

/// Storage implementations. Tests register in-memory versions instead and
/// then call [registerApplication] unchanged.
void registerIsarStorage(GetIt sl, Isar isar) {
  sl
    ..registerSingleton<Isar>(isar)
    ..registerLazySingleton<TransactionRepository>(
      () => IsarTransactionRepository(isar),
    )
    ..registerLazySingleton<CategoryRepository>(
      () => IsarCategoryRepository(isar),
    )
    ..registerLazySingleton<BudgetRepository>(() => IsarBudgetRepository(isar))
    ..registerLazySingleton<List<CategoryUsageChecker>>(
      () => [IsarTransactionCategoryUsage(isar), IsarBudgetCategoryUsage(isar)],
    );
}

/// Domain services, use cases and cubits. Depends only on the abstractions
/// registered by a storage module.
void registerApplication(GetIt sl, {Clock clock = const SystemClock()}) {
  sl
    ..registerSingleton<Clock>(clock)
    // One repository object, also exposed through its narrower interfaces.
    ..registerLazySingleton<TransactionReader>(
      () => sl<TransactionRepository>(),
    )
    ..registerLazySingleton<TransactionWriter>(
      () => sl<TransactionRepository>(),
    )
    ..registerLazySingleton(() => CategorySeeder(sl()))
    // Use cases
    ..registerLazySingleton(
      () => SaveTransaction(sl(), [
        const PositiveAmountRule(),
        NotInFutureRule(sl()),
        CategoryMatchesTypeRule(sl()),
      ]),
    )
    ..registerLazySingleton(() => DeleteCategory(sl(), sl()))
    ..registerLazySingleton(() => WatchMonthlyReport(sl(), sl()))
    ..registerLazySingleton(() => WatchMonthlyTrend(sl()))
    ..registerLazySingleton(() => WatchBudgetProgress(sl(), sl(), sl()))
    // Cubits: a fresh one each time a screen opens.
    ..registerFactory(() => DashboardCubit(sl(), sl()))
    ..registerFactory(() => TransactionListCubit(sl(), sl(), sl()))
    ..registerFactory(() => TransactionFormCubit(sl(), sl(), sl(), sl()))
    ..registerFactory(() => CategoriesCubit(sl(), sl()))
    ..registerFactory(() => BudgetsCubit(sl(), sl(), sl()));
}
