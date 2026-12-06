import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:personal_finance_management/app/app.dart';
import 'package:personal_finance_management/app/di/injection.dart';
import 'package:personal_finance_management/app/router.dart';
import 'package:personal_finance_management/core/presentation/money_formatter.dart';
import 'package:personal_finance_management/features/budgets/domain/repositories/budget_repository.dart';
import 'package:personal_finance_management/features/categories/data/category_seeder.dart';
import 'package:personal_finance_management/features/categories/domain/repositories/category_repository.dart';
import 'package:personal_finance_management/features/categories/domain/repositories/category_usage_checker.dart';
import 'package:personal_finance_management/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:personal_finance_management/features/transactions/presentation/widgets/transaction_tile.dart';

import '../fakes/in_memory_budget_repository.dart';
import '../fakes/in_memory_category_repository.dart';
import '../fakes/in_memory_transaction_repository.dart';
import '../helpers/fixed_clock.dart';

/// Runs the real app, wired by the real `registerApplication`, on in-memory
/// storage instead of Isar. Only the storage module is swapped.
void main() {
  late GetIt sl;

  setUp(() async {
    sl = GetIt.asNewInstance();
    sl
      ..registerSingleton<TransactionRepository>(
        InMemoryTransactionRepository(),
      )
      ..registerSingleton<CategoryRepository>(InMemoryCategoryRepository())
      ..registerSingleton<BudgetRepository>(InMemoryBudgetRepository())
      ..registerSingleton<List<CategoryUsageChecker>>(const []);
    registerApplication(sl, clock: FixedClock(DateTime(2026, 3, 15, 12)));
    await sl<CategorySeeder>().seedIfEmpty();
  });

  testWidgets('add an expense and see it on the list and the overview', (
    tester,
  ) async {
    await tester.pumpWidget(
      FinanceApp(
        router: buildRouter(sl),
        clock: sl(),
        moneyFormatter: MoneyFormatter('en_US'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('March 2026'), findsOneWidget);
    expect(find.text('No expenses this month'), findsOneWidget);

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
    expect(find.text('No expenses this month'), findsNothing);
    expect(find.textContaining('Groceries'), findsWidgets);
  });
}
