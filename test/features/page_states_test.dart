import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/features/budgets/domain/entities/budget_progress.dart';
import 'package:personal_finance_management/features/budgets/presentation/cubit/budgets_cubit.dart';
import 'package:personal_finance_management/features/budgets/presentation/cubit/budgets_state.dart';
import 'package:personal_finance_management/features/budgets/presentation/pages/budgets_page.dart';
import 'package:personal_finance_management/features/categories/presentation/cubit/categories_cubit.dart';
import 'package:personal_finance_management/features/categories/presentation/cubit/categories_state.dart';
import 'package:personal_finance_management/features/categories/presentation/pages/categories_page.dart';
import 'package:personal_finance_management/features/dashboard/domain/entities/monthly_report.dart';
import 'package:personal_finance_management/features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:personal_finance_management/features/dashboard/presentation/cubit/dashboard_state.dart';
import 'package:personal_finance_management/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/categorized_transaction.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/category_expense.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_totals.dart';
import 'package:personal_finance_management/features/transactions/presentation/cubit/transaction_details_cubit.dart';
import 'package:personal_finance_management/features/transactions/presentation/cubit/transaction_details_state.dart';
import 'package:personal_finance_management/features/transactions/presentation/cubit/transaction_list_cubit.dart';
import 'package:personal_finance_management/features/transactions/presentation/cubit/transaction_list_state.dart';
import 'package:personal_finance_management/features/transactions/presentation/pages/transaction_details_page.dart';
import 'package:personal_finance_management/features/transactions/presentation/pages/transactions_page.dart';

import '../helpers/page_harness.dart';
import '../helpers/test_data.dart';

class _MockDashboardCubit extends MockCubit<DashboardState>
    implements DashboardCubit {}

class _MockListCubit extends MockCubit<TransactionListState>
    implements TransactionListCubit {}

class _MockDetailsCubit extends MockCubit<TransactionDetailsState>
    implements TransactionDetailsCubit {}

class _MockBudgetsCubit extends MockCubit<BudgetsState>
    implements BudgetsCubit {}

class _MockCategoriesCubit extends MockCubit<CategoriesState>
    implements CategoriesCubit {}

/// Every screen shows its loading, empty, error and loaded states. Cubits
/// are mocked: this checks only what each state looks like.
void main() {
  final groceries = aCategory(id: 1, name: 'Groceries');
  final salary = aCategory(id: 2, name: 'Salary', type: TransactionType.income);
  final shop = CategorizedTransaction(
    transaction: aTransaction(id: 1, title: 'Weekly shop', categoryId: 1),
    category: groceries,
  );
  final pay = CategorizedTransaction(
    transaction: aTransaction(
      id: 2,
      title: 'March salary',
      type: TransactionType.income,
      amountMinor: 300000,
      categoryId: 2,
    ),
    category: salary,
  );

  group('Dashboard', () {
    late _MockDashboardCubit cubit;
    setUp(() => cubit = _MockDashboardCubit());

    Future<void> pump(WidgetTester tester, DashboardState state) {
      when(() => cubit.state).thenReturn(state);
      return pumpPage(
        tester,
        const DashboardPage(),
        providers: [BlocProvider<DashboardCubit>.value(value: cubit)],
      );
    }

    testWidgets('loading', (tester) async {
      await pump(tester, const DashboardState.loading());
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('empty', (tester) async {
      await pump(tester, const DashboardState.empty());
      expect(find.text('Nothing to show yet'), findsOneWidget);
    });

    testWidgets('error', (tester) async {
      await pump(tester, const DashboardState.failure('Disk is full.'));
      expect(find.text('Disk is full.'), findsOneWidget);
    });

    testWidgets('loaded: summary, breakdown and recent transactions', (
      tester,
    ) async {
      await pump(
        tester,
        DashboardState.loaded(
          report: MonthlyReport(
            month: march2026,
            totals: const TransactionTotals(
              income: Money(300000),
              expense: Money(1000),
            ),
            expensesByCategory: [
              CategoryExpense(
                category: groceries,
                amount: const Money(1000),
                share: 1,
              ),
            ],
            metrics: const [],
            recent: [pay, shop],
          ),
          trend: [
            const MonthlyTrendPoint(
              month: march2026,
              totals: TransactionTotals(
                income: Money(300000),
                expense: Money(1000),
              ),
            ),
          ],
        ),
      );

      expect(find.text('+\$2,990.00'), findsOneWidget);
      expect(find.text('\$3,000.00'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('March salary'), 200);
      expect(find.text('Recent transactions'), findsOneWidget);
      expect(find.text('+\$3,000.00'), findsOneWidget);
      expect(find.text('-\$10.00'), findsOneWidget);
    });
  });

  group('Transactions', () {
    late _MockListCubit cubit;
    setUp(() => cubit = _MockListCubit());

    Future<void> pump(WidgetTester tester, TransactionListState state) {
      when(() => cubit.state).thenReturn(state);
      return pumpPage(
        tester,
        const TransactionsPage(),
        providers: [BlocProvider<TransactionListCubit>.value(value: cubit)],
      );
    }

    testWidgets('loading', (tester) async {
      await pump(tester, const TransactionListState());
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('empty month', (tester) async {
      await pump(
        tester,
        const TransactionListState(
          view: TransactionListView.empty(filtered: false),
        ),
      );
      expect(find.text('No transactions this month'), findsOneWidget);
      expect(find.text('Clear filters'), findsNothing);
    });

    testWidgets('nothing matching offers to clear filters', (tester) async {
      await pump(
        tester,
        const TransactionListState(
          search: 'zzz',
          view: TransactionListView.empty(filtered: true),
        ),
      );
      await tester.tap(find.text('Clear filters'));
      verify(cubit.clearFilters).called(1);
    });

    testWidgets('error', (tester) async {
      await pump(
        tester,
        const TransactionListState(
          view: TransactionListView.failure('Disk is full.'),
        ),
      );
      expect(find.text('Disk is full.'), findsOneWidget);
    });

    testWidgets('loaded: signed amounts and month totals', (tester) async {
      await pump(
        tester,
        TransactionListState(
          categories: [groceries, salary],
          view: TransactionListView.loaded(
            days: [
              TransactionDay(day: DateTime(2026, 3, 10), items: [pay, shop]),
            ],
            totals: const TransactionTotals(
              income: Money(300000),
              expense: Money(1000),
            ),
          ),
        ),
      );
      expect(find.text('+\$3,000.00'), findsOneWidget);
      expect(find.text('-\$10.00'), findsOneWidget);
      expect(find.text('+\$2,990.00'), findsOneWidget);
    });

    testWidgets('typing in search and choosing filters reach the cubit', (
      tester,
    ) async {
      await pump(
        tester,
        TransactionListState(
          categories: [groceries, salary],
          view: const TransactionListView.empty(filtered: false),
        ),
      );

      await tester.enterText(
        find.byKey(const Key('transactionSearch')),
        'rent',
      );
      await tester.tap(find.text('Income'));
      await tester.tap(find.byKey(const Key('categoryFilter')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Salary').last);

      verify(() => cubit.search('rent')).called(1);
      verify(() => cubit.filterByType(TransactionType.income)).called(1);
      verify(() => cubit.filterByCategory(2)).called(1);
    });
  });

  group('Transaction details', () {
    late _MockDetailsCubit cubit;
    setUp(() => cubit = _MockDetailsCubit());

    Future<void> pump(WidgetTester tester, TransactionDetailsState state) {
      when(() => cubit.state).thenReturn(state);
      return pumpPage(
        tester,
        const TransactionDetailsPage(id: 1),
        providers: [BlocProvider<TransactionDetailsCubit>.value(value: cubit)],
      );
    }

    testWidgets('loading', (tester) async {
      await pump(tester, const TransactionDetailsState.loading());
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.byTooltip('Edit'), findsNothing);
    });

    testWidgets('not found', (tester) async {
      await pump(tester, const TransactionDetailsState.notFound());
      expect(find.text('Transaction not found'), findsOneWidget);
    });

    testWidgets('error', (tester) async {
      await pump(
        tester,
        const TransactionDetailsState.failure('Disk is full.'),
      );
      expect(find.text('Disk is full.'), findsOneWidget);
    });

    testWidgets('loaded: every field, plus edit and delete', (tester) async {
      await pump(
        tester,
        TransactionDetailsState.loaded(
          shop.copyWith(
            transaction: shop.transaction.copyWith(description: 'Big shop'),
          ),
        ),
      );
      expect(find.text('Weekly shop'), findsOneWidget);
      expect(find.text('-\$10.00'), findsOneWidget);
      expect(find.text('Expense'), findsOneWidget);
      expect(find.text('Groceries'), findsOneWidget);
      expect(find.text('Big shop'), findsOneWidget);
      expect(find.byTooltip('Edit'), findsOneWidget);
      expect(find.byTooltip('Delete'), findsOneWidget);
    });
  });

  group('Budgets', () {
    late _MockBudgetsCubit cubit;
    setUp(() => cubit = _MockBudgetsCubit());

    Future<void> pump(WidgetTester tester, BudgetsState state) {
      when(() => cubit.state).thenReturn(state);
      return pumpPage(
        tester,
        const BudgetsPage(),
        providers: [BlocProvider<BudgetsCubit>.value(value: cubit)],
      );
    }

    testWidgets('loading', (tester) async {
      await pump(tester, const BudgetsState.loading());
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('empty offers to copy last month', (tester) async {
      await pump(tester, BudgetsState.empty(unbudgetedCategories: [groceries]));
      expect(find.text('No budgets this month'), findsOneWidget);
      expect(find.text("Copy last month's budgets"), findsOneWidget);
      expect(find.text('Add'), findsOneWidget);
    });

    testWidgets('error', (tester) async {
      await pump(tester, const BudgetsState.failure('Disk is full.'));
      expect(find.text('Disk is full.'), findsOneWidget);
    });

    testWidgets('loaded: remaining amount and the exceeded indicator', (
      tester,
    ) async {
      await pump(
        tester,
        BudgetsState.loaded(
          progress: [
            BudgetProgress(
              category: groceries,
              limit: const Money(10000),
              spent: const Money(4000),
            ),
            BudgetProgress(
              category: aCategory(id: 3, name: 'Dining'),
              limit: const Money(5000),
              spent: const Money(6500),
            ),
          ],
          unbudgetedCategories: const [],
        ),
      );
      expect(find.text('\$60.00 left'), findsOneWidget);
      expect(find.text('\$15.00 over budget'), findsOneWidget);
      expect(find.text('Add'), findsNothing);
    });
  });

  group('Categories', () {
    late _MockCategoriesCubit cubit;
    setUp(() => cubit = _MockCategoriesCubit());

    Future<void> pump(WidgetTester tester, CategoriesState state) {
      when(() => cubit.state).thenReturn(state);
      return pumpPage(
        tester,
        const CategoriesPage(),
        providers: [BlocProvider<CategoriesCubit>.value(value: cubit)],
      );
    }

    testWidgets('loading', (tester) async {
      await pump(tester, const CategoriesState.loading());
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('empty', (tester) async {
      await pump(tester, const CategoriesState.empty());
      expect(find.text('No categories'), findsOneWidget);
    });

    testWidgets('error', (tester) async {
      await pump(tester, const CategoriesState.failure('Disk is full.'));
      expect(find.text('Disk is full.'), findsOneWidget);
    });

    testWidgets('loaded: grouped by type, defaults marked', (tester) async {
      await pump(
        tester,
        CategoriesState.loaded([
          groceries.copyWith(isDefault: true),
          aCategory(id: 3, name: 'Pets'),
          salary,
        ]),
      );
      expect(find.text('Expenses'), findsOneWidget);
      expect(find.text('Income'), findsOneWidget);
      expect(find.text('Default'), findsOneWidget);
      expect(find.text('Pets'), findsOneWidget);
    });
  });
}
