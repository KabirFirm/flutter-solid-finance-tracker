import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import 'app/app.dart';
import 'app/database.dart';
import 'app/di/injection.dart';
import 'app/router.dart';
import 'core/domain/clock.dart';
import 'core/presentation/money_formatter.dart';
import 'features/categories/data/category_seeder.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final locale = Intl.verifiedLocale(
    PlatformDispatcher.instance.locale.toLanguageTag().replaceAll('-', '_'),
    NumberFormat.localeExists,
    onFailure: (_) => 'en_US',
  )!;
  Intl.defaultLocale = locale;
  await initializeDateFormatting(locale);

  final sl = GetIt.instance;
  configureDependencies(sl, await openAppDatabase());
  await sl<CategorySeeder>().seedIfEmpty();

  runApp(
    FinanceApp(
      router: buildRouter(sl),
      clock: sl<Clock>(),
      moneyFormatter: MoneyFormatter(locale),
    ),
  );
}
