import 'package:get_it/get_it.dart';
import 'package:isar_community/isar.dart';

import '../../../features/budgets/data/repositories/isar_budget_repository.dart';
import '../../../features/budgets/domain/repositories/budget_repository.dart';
import '../../../features/budgets/domain/usecases/copy_budgets_from_previous_month.dart';
import '../../../features/budgets/domain/usecases/set_budget.dart';
import '../../../features/budgets/domain/usecases/watch_budget_progress.dart';
import '../../../features/budgets/presentation/cubit/budgets_cubit.dart';

abstract final class BudgetsModule {
  /// Step 3.
  static void registerStorage(GetIt sl) =>
      sl.registerLazySingleton<BudgetRepository>(
        () => IsarBudgetRepository(sl<Isar>()),
      );

  /// Step 4.
  static void registerDomain(GetIt sl) => sl
    ..registerLazySingleton<BudgetReader>(() => sl<BudgetRepository>())
    ..registerLazySingleton(() => SetBudget(sl(), sl()))
    ..registerLazySingleton(() => CopyBudgetsFromPreviousMonth(sl(), sl()))
    ..registerLazySingleton(() => WatchBudgetProgress(sl(), sl(), sl()));

  /// Step 5.
  static void registerPresentation(GetIt sl) =>
      sl.registerFactory(() => BudgetsCubit(sl(), sl(), sl(), sl(), sl()));
}
