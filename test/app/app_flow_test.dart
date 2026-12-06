import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:personal_finance_management/app/app.dart';
import 'package:personal_finance_management/app/di/injection.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/features/budgets/domain/usecases/set_budget.dart';
import 'package:personal_finance_management/features/categories/data/category_seeder.dart';
import 'package:personal_finance_management/features/categories/domain/repositories/category_repository.dart';
import 'package:personal_finance_management/features/transactions/domain/usecases/save_transaction.dart';
import 'package:personal_finance_management/features/transactions/presentation/widgets/transaction_tile.dart';

import '../helpers/fixed_clock.dart';
import '../helpers/test_data.dart';
import '../helpers/test_injection.dart';

/// Runs the real app, wired by the real `registerApplication`, on in-memory
/// storage instead of Isar. Only the storage module is swapped.
void main() {
  late GetIt sl;

  setUp(() async {
    sl = GetIt.asNewInstance();
    registerInMemoryStorage(sl);
    registerApplication(
      sl,
      locale: 'en_US',
      clock: FixedClock(DateTime(2026, 3, 15, 12)),
    );
    await sl<CategorySeeder>().seedIfEmpty();
  });

  testWidgets('add an expense and see it on the list and the overview', (
    tester,
  ) async {
    await tester.pumpWidget(
      FinanceApp(router: sl(), clock: sl(), moneyFormatter: sl()),
    );
    await tester.pumpAndSettle();
    expect(find.text('March 2026'), findsOneWidget);
    expect(find.text('Nothing to show yet'), findsOneWidget);

    await tester.tap(find.text('Transactions'));
    await tester.pumpAndSettle();
    expect(find.text('No transactions this month'), findsOneWidget);

    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('titleField')), 'Weekly shop');
    await tester.enterText(find.byKey(const Key('amountField')), '42.50');
    await tester.tap(find.text('Groceries'));
    await tester.ensureVisible(find.text('Save'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    final tile = find.byType(TransactionTile);
    expect(tile, findsOneWidget);
    expect(
      find.descendant(of: tile, matching: find.text('-\$42.50')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: tile, matching: find.text('Weekly shop')),
      findsOneWidget,
    );

    await tester.tap(find.text('Overview'));
    await tester.pumpAndSettle();
    expect(find.text('Nothing to show yet'), findsNothing);
    expect(find.textContaining('Groceries'), findsWidgets);
  });

  group('with saved data', () {
    setUp(() async {
      final categories = await sl<CategoryReader>().watchAll().first;
      int idOf(String name) => categories.firstWhere((c) => c.name == name).id!;
      final save = sl<SaveTransaction>();
      await save(
        anInput(
          title: 'Cinema tickets',
          categoryId: idOf('Entertainment'),
          transactionDate: DateTime(2026, 3, 12),
        ),
      );
      await save(
        anInput(
          title: 'March salary',
          type: TransactionType.income,
          amountMinor: 300000,
          categoryId: idOf('Salary'),
          transactionDate: DateTime(2026, 3, 1),
        ),
      );
      await sl<SetBudget>()(
        categoryId: idOf('Entertainment'),
        month: march2026,
        monthlyLimit: const Money(500),
      );
    });

    testWidgets('search, open details, delete and undo', (tester) async {
      await tester.pumpWidget(
        FinanceApp(router: sl(), clock: sl(), moneyFormatter: sl()),
      );
      await tester.pumpAndSettle();

      // The overview lists recent transactions; one opens its details.
      await tester.scrollUntilVisible(find.text('Cinema tickets'), 200);
      await tester.ensureVisible(find.text('Cinema tickets'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cinema tickets'));
      await tester.pumpAndSettle();
      expect(find.text('Transaction'), findsOneWidget);
      expect(find.text('Entertainment'), findsWidgets);
      await tester.pageBack();
      await tester.pumpAndSettle();

      await tester.tap(find.text('Transactions'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const Key('transactionSearch')),
        'salary',
      );
      await tester.pumpAndSettle();
      expect(find.byType(TransactionTile), findsOneWidget);
      expect(find.text('March salary'), findsOneWidget);

      await tester.tap(find.text('March salary'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Delete'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
      await tester.pumpAndSettle();

      expect(find.text('Nothing matches'), findsOneWidget);
      expect(find.text('Transaction deleted'), findsOneWidget);

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(find.text('March salary'), findsOneWidget);
    });

    testWidgets('the budget shows it is exceeded', (tester) async {
      await tester.pumpWidget(
        FinanceApp(router: sl(), clock: sl(), moneyFormatter: sl()),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Budgets'));
      await tester.pumpAndSettle();

      expect(find.text('\$5.00 over budget'), findsOneWidget);
    });

    for (final (name, size, textScale) in [
      ('small phone', const Size(320, 568), 1.0),
      ('small phone, large text', const Size(320, 568), 1.5),
      ('large phone', const Size(430, 932), 1.0),
    ]) {
      testWidgets('every screen lays out on a $name', (tester) async {
        tester.view
          ..physicalSize = size
          ..devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = textScale;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

        await tester.pumpWidget(
          FinanceApp(router: sl(), clock: sl(), moneyFormatter: sl()),
        );
        await tester.pumpAndSettle();
        for (final tab in ['Transactions', 'Budgets', 'Categories']) {
          await tester.tap(find.text(tab).last);
          await tester.pumpAndSettle();
        }
        await tester.tap(find.text('Transactions').last);
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.text('Cinema tickets'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Cinema tickets'));
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip('Edit'));
        await tester.pumpAndSettle();

        // A RenderFlex overflow is reported as an exception.
        expect(tester.takeException(), isNull);
      });
    }
  });
}
