import 'package:get_it/get_it.dart';
import 'package:isar_community/isar.dart';

import '../../../features/transactions/data/repositories/isar_transaction_repository.dart';
import '../../../features/transactions/domain/repositories/transaction_repository.dart';
import '../../../features/transactions/domain/usecases/save_transaction.dart';
import '../../../features/transactions/domain/validation/transaction_rules.dart';
import '../../../features/transactions/domain/validation/transaction_validator.dart';
import '../../../features/transactions/presentation/cubit/transaction_details_cubit.dart';
import '../../../features/transactions/presentation/cubit/transaction_form_cubit.dart';
import '../../../features/transactions/presentation/cubit/transaction_list_cubit.dart';

abstract final class TransactionsModule {
  /// Step 3: the Isar repository, registered against its domain interface.
  static void registerStorage(GetIt sl) =>
      sl.registerLazySingleton<TransactionRepository>(
        () => IsarTransactionRepository(sl<Isar>()),
      );

  /// Step 4: narrow views of the repository, validation and use cases.
  static void registerDomain(GetIt sl) => sl
    // The same repository object, exposed through its narrower interfaces,
    // so it works with whatever storage was registered (Isar or a fake).
    ..registerLazySingleton<TransactionReader>(
      () => sl<TransactionRepository>(),
    )
    ..registerLazySingleton<TransactionWriter>(
      () => sl<TransactionRepository>(),
    )
    // Add a rule here to enforce it on every save.
    ..registerLazySingleton(
      () => TransactionValidator([
        const TitleRule(),
        const PositiveAmountRule(),
        const DescriptionLengthRule(),
        NotInFutureRule(sl()),
        CategoryMatchesTypeRule(sl()),
        ActiveCategoryRule(sl(), sl()),
      ]),
    )
    ..registerLazySingleton(() => SaveTransaction(sl(), sl(), sl(), sl()));

  /// Step 5: cubits are factories, a fresh one per screen.
  static void registerPresentation(GetIt sl) => sl
    ..registerFactory(() => TransactionListCubit(sl(), sl(), sl()))
    ..registerFactory(() => TransactionFormCubit(sl(), sl(), sl(), sl()))
    ..registerFactory(() => TransactionDetailsCubit(sl(), sl(), sl()));
}
