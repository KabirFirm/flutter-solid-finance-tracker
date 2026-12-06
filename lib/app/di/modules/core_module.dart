import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:isar_community/isar.dart';

import '../../../core/domain/clock.dart';
import '../../../core/presentation/money_formatter.dart';
import '../../router.dart';

/// Services shared by every feature.
abstract final class CoreModule {
  /// Step 1: the open database. Only storage modules read it.
  static void registerDatabase(GetIt sl, Isar database) =>
      sl.registerSingleton<Isar>(database);

  /// The time source, used by validation rules, metrics and cubits.
  static void registerServices(GetIt sl, {required Clock clock}) =>
      sl.registerSingleton<Clock>(clock);

  /// Step 6: application-level objects built last because they reach into
  /// everything above (the router creates every cubit).
  static void registerApplication(GetIt sl, {required String locale}) => sl
    ..registerSingleton<MoneyFormatter>(MoneyFormatter(locale))
    ..registerLazySingleton<GoRouter>(() => buildRouter(sl));
}
