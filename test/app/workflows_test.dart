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
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_filter.dart';
import 'package:personal_finance_management/features/transactions/domain/usecases/save_transaction.dart';
import 'package:personal_finance_management/features/transactions/presentation/widgets/transaction_tile.dart';

import '../helpers/fixed_clock.dart';
import '../helpers/test_data.dart';
import '../helpers/test_injection.dart';

/// User workflows through the real router, screens, cubits, use cases and
/// wiring. Only storage is in memory; `registerApplication` is the app's own.
void main() {
  late GetIt sl;
  late InMemoryStorage storage;

  setUp(() async {
    sl = GetIt.asNewInstance();
    storage = registerInMemoryStorage(sl);
    registerApplication(
      sl,
      locale: 'en_US',
      clock: FixedClock(DateTime(2026, 3, 15, 12)),
    );
    await sl<CategorySeeder>().seedIfEmpty();
  });

  tearDown(() => sl.reset());

  Future<int> categoryId(String name) async =>
      (await sl<CategoryReader>().watchAll().first)
          .firstWhere((c) => c.name == name)
          .id!;

  Future<void> startApp(WidgetTester tester) async {
    await tester.pumpWidget(
      FinanceApp(router: sl(), clock: sl(), moneyFormatter: sl()),
    );
    await tester.pumpAndSettle();
  }

  Future<void> openTab(WidgetTester tester, String tab) async {
    await tester.tap(find.text(tab).last);
    await tester.pumpAndSettle();
  }

  Future<void> tapVisible(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Finder formTypeSegment(String label) => find.descendant(
    of: find.byType(SegmentedButton<TransactionType>),
    matching: find.text(label),
  );

  Future<int> storedCount() async =>
      (await storage.transactions
              .watch(TransactionFilter.month(march2026))
              .first)
          .length;

  group('transactions', () {
    testWidgets('add income: shown as income on the list and the balance', (
      tester,
    ) async {
      await startApp(tester);
      await openTab(tester, 'Transactions');

      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();
      await tester.tap(formTypeSegment('Income'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('titleField')), 'Salary');
      await tester.enterText(find.byKey(const Key('amountField')), '2500');
      await tester.tap(find.widgetWithText(ChoiceChip, 'Salary'));
      await tapVisible(tester, find.text('Save'));

      expect(find.text('+\$2,500.00'), findsWidgets);
      final saved = (await storage.transactions.getById(1))!;
      expect(saved.type, TransactionType.income);

      await openTab(tester, 'Overview');
      expect(find.text('+\$2,500.00'), findsWidgets);
    });

    testWidgets('invalid input: every problem is shown and nothing is saved', (
      tester,
    ) async {
      await startApp(tester);
      await openTab(tester, 'Transactions');
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();

      // Unreadable input is caught by the form.
      await tapVisible(tester, find.text('Save'));
      expect(find.text('Enter an amount such as 12.50'), findsOneWidget);
      expect(find.text('Choose a category.'), findsOneWidget);

      // Readable but breaking the domain rules.
      await tester.enterText(find.byKey(const Key('amountField')), '0');
      await tester.tap(find.widgetWithText(ChoiceChip, 'Groceries'));
      await tapVisible(tester, find.text('Save'));
      expect(find.text('Enter a title.'), findsOneWidget);
      expect(find.text('Amount must be greater than zero.'), findsOneWidget);

      expect(await storedCount(), 0);
    });

    testWidgets('update: edit from the details screen and see the change', (
      tester,
    ) async {
      await sl<SaveTransaction>()(
        anInput(title: 'Lunch', categoryId: await categoryId('Dining')),
      );
      await startApp(tester);
      await openTab(tester, 'Transactions');
      await tester.tap(find.text('Lunch'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Edit'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('amountField')), '18.40');
      await tapVisible(tester, find.text('Save'));

      // Back on the details screen, reloaded.
      expect(find.text('-\$18.40'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byType(TransactionTile),
          matching: find.text('-\$18.40'),
        ),
        findsOneWidget,
      );
      expect(await storedCount(), 1);
    });

    testWidgets('delete by swiping, then undo', (tester) async {
      await sl<SaveTransaction>()(
        anInput(title: 'Taxi', categoryId: await categoryId('Transport')),
      );
      await startApp(tester);
      await openTab(tester, 'Transactions');

      await tester.drag(find.text('Taxi'), const Offset(-600, 0));
      await tester.pumpAndSettle();
      expect(find.text('No transactions this month'), findsOneWidget);
      expect(await storedCount(), 0);

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(find.text('Taxi'), findsOneWidget);
      expect(await storedCount(), 1);
    });

    testWidgets('monthly filtering: the month switcher drives every tab', (
      tester,
    ) async {
      final rent = await categoryId('Housing');
      await sl<SaveTransaction>()(
        anInput(
          title: 'February rent',
          amountMinor: 90000,
          categoryId: rent,
          transactionDate: DateTime(2026, 2, 1),
        ),
      );
      await sl<SaveTransaction>()(
        anInput(title: 'March shop', categoryId: await categoryId('Groceries')),
      );
      await startApp(tester);
      await openTab(tester, 'Transactions');
      expect(find.text('March shop'), findsOneWidget);
      expect(find.text('February rent'), findsNothing);

      await tester.tap(find.byTooltip('Previous month'));
      await tester.pumpAndSettle();
      expect(find.text('February 2026'), findsOneWidget);
      expect(find.text('February rent'), findsOneWidget);
      expect(find.text('March shop'), findsNothing);

      // The overview follows the same selected month.
      await openTab(tester, 'Overview');
      expect(find.text('February 2026'), findsOneWidget);
      expect(find.text('-\$900.00'), findsOneWidget);

      await tester.tap(find.byTooltip('Next month'));
      await tester.pumpAndSettle();
      expect(find.text('-\$10.00'), findsOneWidget);
    });
  });

  group('budgets', () {
    testWidgets('set a limit, see what is left, then remove it', (
      tester,
    ) async {
      await sl<SaveTransaction>()(
        anInput(amountMinor: 4500, categoryId: await categoryId('Groceries')),
      );
      await startApp(tester);
      await openTab(tester, 'Budgets');
      expect(find.text('No budgets this month'), findsOneWidget);

      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Category'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Groceries').last);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, 'Monthly limit'),
        '200',
      );
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(find.text('\$45.00 of \$200.00'), findsOneWidget);
      expect(find.text('\$155.00 left'), findsOneWidget);

      await tester.tap(find.text('\$155.00 left'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Remove'));
      await tester.pumpAndSettle();
      expect(find.text('No budgets this month'), findsOneWidget);
    });

    testWidgets('an unreadable limit is rejected in the dialog', (
      tester,
    ) async {
      await startApp(tester);
      await openTab(tester, 'Budgets');
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(find.text('Choose a category.'), findsOneWidget);
      expect(find.text('New budget'), findsOneWidget);
    });

    testWidgets("copy last month's budgets", (tester) async {
      await sl<SetBudget>()(
        categoryId: await categoryId('Dining'),
        month: march2026.previous(),
        monthlyLimit: const Money(15000),
      );
      await startApp(tester);
      await openTab(tester, 'Budgets');

      await tester.tap(find.text("Copy last month's budgets"));
      await tester.pumpAndSettle();

      expect(find.text('Copied 1 budget from last month'), findsOneWidget);
      expect(find.text('\$150.00 left'), findsOneWidget);
    });
  });

  group('categories', () {
    testWidgets('the defaults are listed and marked', (tester) async {
      await startApp(tester);
      await openTab(tester, 'Categories');

      expect(find.text('Default'), findsWidgets);
      await tester.scrollUntilVisible(find.text('Groceries'), 100);
      expect(find.text('Groceries'), findsOneWidget);
    });

    testWidgets('deleting archives a used category, deletes an unused one', (
      tester,
    ) async {
      await sl<SaveTransaction>()(
        anInput(categoryId: await categoryId('Bills')),
      );
      await startApp(tester);
      await openTab(tester, 'Categories');

      Future<void> delete(String name) async {
        // Income is listed first, so later deletes only scroll down.
        await tester.scrollUntilVisible(find.byTooltip('Delete $name'), 100);
        await tapVisible(tester, find.byTooltip('Delete $name'));
        await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
        await tester.pumpAndSettle();
      }

      await delete('Gifts');
      expect(find.text('"Gifts" deleted'), findsOneWidget);
      expect(
        (await storage.categories.watchAll(includeArchived: true).first).map(
          (c) => c.name,
        ),
        isNot(contains('Gifts')),
      );

      await delete('Bills');
      expect(find.textContaining('"Bills" archived'), findsOneWidget);
      expect(
        (await storage.categories.getById(await _idIn(storage, 'Bills')))
            ?.isArchived,
        isTrue,
      );
    });

    testWidgets('create a custom category and use it for a transaction', (
      tester,
    ) async {
      await startApp(tester);
      await openTab(tester, 'Categories');

      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Enter a name.'), findsOneWidget);

      await tester.enterText(find.widgetWithText(TextField, 'Name'), ' Pets ');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(find.text('Pets'), 100);
      expect(find.text('Pets'), findsOneWidget);

      await openTab(tester, 'Transactions');
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(ChoiceChip, 'Pets'), findsOneWidget);
    });
  });
}

Future<int> _idIn(InMemoryStorage storage, String name) async =>
    (await storage.categories.watchAll(includeArchived: true).first)
        .firstWhere((c) => c.name == name)
        .id!;
