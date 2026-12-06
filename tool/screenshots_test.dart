// Renders the real app into docs/screenshots/*.png.
//
//   flutter test tool/screenshots_test.dart --update-goldens
//
// Every pixel comes from the app's own widgets, router, cubits and use
// cases. Only storage is in memory, filled with the demo data below through
// the real use cases, so validation applies to it too. Lives outside test/
// because golden images differ slightly between machines.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:personal_finance_management/app/app.dart';
import 'package:personal_finance_management/app/di/injection.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/core/domain/year_month.dart';
import 'package:personal_finance_management/features/budgets/domain/usecases/set_budget.dart';
import 'package:personal_finance_management/features/categories/data/category_seeder.dart';
import 'package:personal_finance_management/features/categories/domain/repositories/category_repository.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_input.dart';
import 'package:personal_finance_management/features/transactions/domain/usecases/save_transaction.dart';

import '../test/helpers/fixed_clock.dart';
import '../test/helpers/test_injection.dart';

const _phone = Size(412, 892);
const _pixelRatio = 2.0;

Future<void> _loadFonts() async {
  final fonts = Directory(
    '${Platform.environment['FLUTTER_ROOT'] ?? _flutterRoot()}'
    '/bin/cache/artifacts/material_fonts',
  );
  Future<ByteData> read(String name) async =>
      ByteData.sublistView(await File('${fonts.path}/$name').readAsBytes());
  final roboto = FontLoader('Roboto');
  for (final weight in ['Regular', 'Medium', 'Bold', 'Light']) {
    roboto.addFont(read('Roboto-$weight.ttf'));
  }
  await roboto.load();
  await (FontLoader(
    'MaterialIcons',
  )..addFont(read('MaterialIcons-Regular.otf'))).load();
}

String _flutterRoot() =>
    File(Platform.resolvedExecutable).parent.parent.parent.parent.parent.path;

Future<void> _seedDemoData(GetIt sl) async {
  final categories = {
    for (final c in await sl<CategoryReader>().watchAll().first) c.name: c.id!,
  };
  final save = sl<SaveTransaction>();
  Future<void> add(
    String title,
    String category,
    int cents,
    DateTime date, {
    TransactionType type = TransactionType.expense,
    String? description,
  }) => save(
    TransactionInput(
      title: title,
      amount: Money(cents),
      type: type,
      categoryId: categories[category]!,
      transactionDate: date,
      description: description,
    ),
  );

  // Five earlier months, for the trend chart.
  final earlier = [
    (2025, 10, 182000, 241500),
    (2025, 11, 0, 236890),
    (2025, 12, 95000, 298440),
    (2026, 1, 0, 228310),
    (2026, 2, 40000, 239925),
  ];
  for (final (year, month, extra, spent) in earlier) {
    await add(
      'Salary',
      'Salary',
      420000,
      DateTime(year, month),
      type: TransactionType.income,
    );
    if (extra > 0) {
      await add(
        'Freelance project',
        'Freelance',
        extra,
        DateTime(year, month, 15),
        type: TransactionType.income,
      );
    }
    await add('Rent', 'Housing', 145000, DateTime(year, month, 2));
    await add(
      'Groceries',
      'Groceries',
      spent - 145000,
      DateTime(year, month, 12),
    );
  }

  // March 2026, the month on screen.
  await add(
    'Salary',
    'Salary',
    420000,
    DateTime(2026, 3),
    type: TransactionType.income,
    description: 'March payslip',
  );
  await add('Monthly pass', 'Transport', 9500, DateTime(2026, 3));
  await add('Rent', 'Housing', 145000, DateTime(2026, 3, 2));
  await add('Weekly shop', 'Groceries', 8640, DateTime(2026, 3, 3));
  await add('Electricity', 'Bills', 7420, DateTime(2026, 3, 8));
  await add('Internet', 'Bills', 4500, DateTime(2026, 3, 9));
  await add('Weekly shop', 'Groceries', 9215, DateTime(2026, 3, 10));
  await add('Team lunch', 'Dining', 3850, DateTime(2026, 3, 12));
  await add('Cinema', 'Entertainment', 2400, DateTime(2026, 3, 14));
  await add('Weekly shop', 'Groceries', 7860, DateTime(2026, 3, 17));
  await add(
    'Logo design',
    'Freelance',
    65000,
    DateTime(2026, 3, 18),
    type: TransactionType.income,
    description: 'Invoice #1042',
  );
  await add('Pharmacy', 'Health', 1890, DateTime(2026, 3, 19));
  await add('Pizza night', 'Dining', 2780, DateTime(2026, 3, 21));
  await add(
    'Weekly shop',
    'Groceries',
    10430,
    DateTime(2026, 3, 24),
    description: 'Market and bakery',
  );
  await add('Running shoes', 'Shopping', 12999, DateTime(2026, 3, 25));
  await add('Concert tickets', 'Entertainment', 12000, DateTime(2026, 3, 27));

  const march = YearMonth(year: 2026, month: 3);
  for (final (category, cents) in [
    ('Groceries', 40000),
    ('Dining', 6000),
    ('Entertainment', 20000),
    ('Transport', 10000),
  ]) {
    await sl<SetBudget>()(
      categoryId: categories[category]!,
      month: march,
      monthlyLimit: Money(cents),
    );
  }
}

void main() {
  late GetIt sl;

  setUpAll(_loadFonts);

  setUp(() async {
    sl = GetIt.asNewInstance();
    registerInMemoryStorage(sl);
    registerApplication(
      sl,
      locale: 'en_US',
      clock: FixedClock(DateTime(2026, 3, 28, 18)),
    );
    await sl<CategorySeeder>().seedIfEmpty();
    await _seedDemoData(sl);
  });

  tearDown(() => sl.reset());

  Future<void> start(WidgetTester tester, {Brightness? brightness}) async {
    debugDisableShadows = false;
    tester.view
      ..physicalSize = _phone * _pixelRatio
      ..devicePixelRatio = _pixelRatio;
    addTearDown(tester.view.reset);
    if (brightness != null) {
      tester.platformDispatcher.platformBrightnessTestValue = brightness;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    }
    await tester.pumpWidget(
      FinanceApp(router: sl(), clock: sl(), moneyFormatter: sl()),
    );
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> shoot(WidgetTester tester, String name) => expectLater(
    find.byType(FinanceApp),
    matchesGoldenFile('../docs/screenshots/$name.png'),
  );

  testWidgets('overview', (tester) async {
    await start(tester);
    await shoot(tester, 'overview');
    await tester.drag(find.byType(ListView), const Offset(0, -700));
    await tester.pumpAndSettle();
    await shoot(tester, 'overview_charts');
    debugDisableShadows = true;
  });

  testWidgets('overview, dark', (tester) async {
    await start(tester, brightness: Brightness.dark);
    await shoot(tester, 'overview_dark');
    debugDisableShadows = true;
  });

  testWidgets('transactions and details', (tester) async {
    await start(tester);
    await tap(tester, find.text('Transactions').last);
    await shoot(tester, 'transactions');
    await tap(tester, find.text('Weekly shop').first);
    await shoot(tester, 'transaction_details');
    debugDisableShadows = true;
  });

  testWidgets('add transaction', (tester) async {
    await start(tester);
    await tap(tester, find.text('Transactions').last);
    await tap(tester, find.text('Add'));
    // Readable input that breaks two domain rules: no title, zero amount.
    await tester.enterText(find.byKey(const Key('amountField')), '0');
    await tap(tester, find.widgetWithText(ChoiceChip, 'Entertainment'));
    await tap(tester, find.text('Save'));
    await shoot(tester, 'add_transaction_validation');
    debugDisableShadows = true;
  });

  testWidgets('budgets', (tester) async {
    await start(tester);
    await tap(tester, find.text('Budgets').last);
    await shoot(tester, 'budgets');
    debugDisableShadows = true;
  });

  testWidgets('categories', (tester) async {
    await start(tester);
    await tap(tester, find.text('Categories').last);
    await shoot(tester, 'categories');
    debugDisableShadows = true;
  });
}
