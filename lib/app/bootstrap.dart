import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:isar_community/isar.dart';

import '../core/domain/clock.dart';
import '../core/presentation/money_formatter.dart';
import '../features/categories/data/category_seeder.dart';
import 'app.dart';
import 'database.dart';
import 'di/injection.dart';

/// Startup sequence: locale and database (side by side, they are
/// independent), then [initializeApp]. Returns the root widget.
Future<Widget> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  final (locale, database) = await (
    _initializeLocale(),
    openAppDatabase(),
  ).wait;
  return initializeApp(GetIt.instance, database: database, locale: locale);
}

/// Wires every dependency, adds first-run data and builds the root widget.
///
/// Separate from [bootstrap] so tests can start the real app on a temporary
/// database and their own [GetIt] instance.
Future<Widget> initializeApp(
  GetIt sl, {
  required Isar database,
  required String locale,
  Clock clock = const SystemClock(),
}) async {
  configureDependencies(sl, database: database, locale: locale, clock: clock);
  await sl<CategorySeeder>().seedIfEmpty();
  return FinanceApp(
    router: sl<GoRouter>(),
    clock: sl<Clock>(),
    moneyFormatter: sl<MoneyFormatter>(),
  );
}

/// Uses the device locale when intl supports it, otherwise `en_US`.
Future<String> _initializeLocale() async {
  final locale = Intl.verifiedLocale(
    PlatformDispatcher.instance.locale.toLanguageTag().replaceAll('-', '_'),
    NumberFormat.localeExists,
    onFailure: (_) => 'en_US',
  )!;
  Intl.defaultLocale = locale;
  await initializeDateFormatting(locale);
  return locale;
}
