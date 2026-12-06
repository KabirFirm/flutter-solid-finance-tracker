import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import '../core/domain/clock.dart';
import '../core/presentation/money_formatter.dart';
import '../features/categories/data/category_seeder.dart';
import 'app.dart';
import 'database.dart';
import 'di/injection.dart';
import 'router.dart';

/// Startup sequence: locale, database, dependencies, first-run data.
/// Returns the root widget ready for `runApp`.
Future<Widget> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  final locale = await _initializeLocale();

  final sl = GetIt.instance;
  configureDependencies(sl, await openAppDatabase());
  await sl<CategorySeeder>().seedIfEmpty();

  return FinanceApp(
    router: buildRouter(sl),
    clock: sl<Clock>(),
    moneyFormatter: MoneyFormatter(locale),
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
