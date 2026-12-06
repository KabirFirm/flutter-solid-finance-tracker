import 'package:get_it/get_it.dart';
import 'package:isar_community/isar.dart';

import '../../../features/budgets/data/repositories/isar_budget_category_usage.dart';
import '../../../features/categories/data/category_seeder.dart';
import '../../../features/categories/data/repositories/isar_category_repository.dart';
import '../../../features/categories/domain/repositories/category_repository.dart';
import '../../../features/categories/domain/repositories/category_usage_checker.dart';
import '../../../features/categories/domain/usecases/delete_category.dart';
import '../../../features/categories/domain/usecases/save_category.dart';
import '../../../features/categories/presentation/cubit/categories_cubit.dart';
import '../../../features/transactions/data/repositories/isar_transaction_category_usage.dart';

abstract final class CategoriesModule {
  /// Step 3: the Isar repository, plus the usage checkers that other
  /// features provide for the categories port. Each feature that stores
  /// category ids adds its checker to this list.
  static void registerStorage(GetIt sl) => sl
    ..registerLazySingleton<CategoryRepository>(
      () => IsarCategoryRepository(sl<Isar>()),
    )
    ..registerLazySingleton<List<CategoryUsageChecker>>(
      () => [
        IsarTransactionCategoryUsage(sl<Isar>()),
        IsarBudgetCategoryUsage(sl<Isar>()),
      ],
    );

  /// Step 4.
  static void registerDomain(GetIt sl) => sl
    ..registerLazySingleton<CategoryReader>(() => sl<CategoryRepository>())
    ..registerLazySingleton(() => SaveCategory(sl()))
    ..registerLazySingleton(() => DeleteCategory(sl(), sl()))
    // First-run data. Depends only on CategoryRepository, so it seeds a fake
    // store in tests exactly as it seeds Isar in the app.
    ..registerLazySingleton(() => CategorySeeder(sl()));

  /// Step 5.
  static void registerPresentation(GetIt sl) =>
      sl.registerFactory(() => CategoriesCubit(sl(), sl(), sl()));
}
