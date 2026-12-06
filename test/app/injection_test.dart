import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:isar_community/isar.dart';
import 'package:mocktail/mocktail.dart';
import 'package:personal_finance_management/app/app.dart';
import 'package:personal_finance_management/app/bootstrap.dart';
import 'package:personal_finance_management/app/di/injection.dart';
import 'package:personal_finance_management/core/domain/clock.dart';
import 'package:personal_finance_management/core/presentation/money_formatter.dart';
import 'package:personal_finance_management/features/budgets/data/repositories/isar_budget_repository.dart';
import 'package:personal_finance_management/features/budgets/domain/repositories/budget_repository.dart';
import 'package:personal_finance_management/features/budgets/domain/usecases/copy_budgets_from_previous_month.dart';
import 'package:personal_finance_management/features/budgets/domain/usecases/set_budget.dart';
import 'package:personal_finance_management/features/budgets/domain/usecases/watch_budget_progress.dart';
import 'package:personal_finance_management/features/budgets/presentation/cubit/budgets_cubit.dart';
import 'package:personal_finance_management/features/categories/data/category_seeder.dart';
import 'package:personal_finance_management/features/categories/data/repositories/isar_category_repository.dart';
import 'package:personal_finance_management/features/categories/domain/repositories/category_repository.dart';
import 'package:personal_finance_management/features/categories/domain/repositories/category_usage_checker.dart';
import 'package:personal_finance_management/features/categories/domain/usecases/delete_category.dart';
import 'package:personal_finance_management/features/categories/presentation/cubit/categories_cubit.dart';
import 'package:personal_finance_management/features/dashboard/domain/metrics/report_metric.dart';
import 'package:personal_finance_management/features/dashboard/domain/usecases/watch_monthly_report.dart';
import 'package:personal_finance_management/features/dashboard/domain/usecases/watch_monthly_trend.dart';
import 'package:personal_finance_management/features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:personal_finance_management/features/transactions/data/repositories/isar_transaction_repository.dart';
import 'package:personal_finance_management/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:personal_finance_management/features/transactions/domain/usecases/save_transaction.dart';
import 'package:personal_finance_management/features/transactions/domain/validation/transaction_validator.dart';
import 'package:personal_finance_management/features/transactions/presentation/cubit/transaction_details_cubit.dart';
import 'package:personal_finance_management/features/transactions/presentation/cubit/transaction_form_cubit.dart';
import 'package:personal_finance_management/features/transactions/presentation/cubit/transaction_list_cubit.dart';

import '../helpers/fixed_clock.dart';
import '../helpers/isar_test_database.dart';
import '../helpers/test_data.dart';
import '../helpers/test_injection.dart';

class _MockUsageChecker extends Mock implements CategoryUsageChecker {}

/// Resolves one registration of every kind the app uses. Resolving them all
/// also proves there is no circular dependency: GetIt would overflow the
/// stack on a cycle.
final _everyRegistration = <String, Object Function(GetIt)>{
  'Isar': (sl) => sl<Isar>(),
  'Clock': (sl) => sl<Clock>(),
  'TransactionRepository': (sl) => sl<TransactionRepository>(),
  'TransactionReader': (sl) => sl<TransactionReader>(),
  'TransactionWriter': (sl) => sl<TransactionWriter>(),
  'CategoryRepository': (sl) => sl<CategoryRepository>(),
  'CategoryReader': (sl) => sl<CategoryReader>(),
  'BudgetRepository': (sl) => sl<BudgetRepository>(),
  'BudgetReader': (sl) => sl<BudgetReader>(),
  'List<CategoryUsageChecker>': (sl) => sl<List<CategoryUsageChecker>>(),
  'List<ReportMetric>': (sl) => sl<List<ReportMetric>>(),
  'TransactionValidator': (sl) => sl<TransactionValidator>(),
  'CategorySeeder': (sl) => sl<CategorySeeder>(),
  'SaveTransaction': (sl) => sl<SaveTransaction>(),
  'DeleteCategory': (sl) => sl<DeleteCategory>(),
  'SetBudget': (sl) => sl<SetBudget>(),
  'CopyBudgetsFromPreviousMonth': (sl) => sl<CopyBudgetsFromPreviousMonth>(),
  'WatchBudgetProgress': (sl) => sl<WatchBudgetProgress>(),
  'WatchMonthlyReport': (sl) => sl<WatchMonthlyReport>(),
  'WatchMonthlyTrend': (sl) => sl<WatchMonthlyTrend>(),
  'DashboardCubit': (sl) => sl<DashboardCubit>(),
  'TransactionListCubit': (sl) => sl<TransactionListCubit>(),
  'TransactionFormCubit': (sl) => sl<TransactionFormCubit>(),
  'TransactionDetailsCubit': (sl) => sl<TransactionDetailsCubit>(),
  'CategoriesCubit': (sl) => sl<CategoriesCubit>(),
  'BudgetsCubit': (sl) => sl<BudgetsCubit>(),
  'MoneyFormatter': (sl) => sl<MoneyFormatter>(),
  'GoRouter': (sl) => sl<GoRouter>(),
};

void main() {
  group('with Isar storage', () {
    late Isar isar;
    late GetIt sl;

    setUp(() async {
      isar = await openTestIsar();
      sl = GetIt.asNewInstance();
      configureDependencies(sl, database: isar, locale: 'en_US');
    });

    tearDown(() async {
      await sl.reset();
      await closeTestIsar(isar);
    });

    for (final MapEntry(key: name, value: resolve)
        in _everyRegistration.entries) {
      test('resolves $name', () => expect(resolve(sl), isNotNull));
    }

    test('repositories are the Isar implementations', () {
      expect(sl<TransactionRepository>(), isA<IsarTransactionRepository>());
      expect(sl<CategoryRepository>(), isA<IsarCategoryRepository>());
      expect(sl<BudgetRepository>(), isA<IsarBudgetRepository>());
      expect(sl<List<CategoryUsageChecker>>(), hasLength(2));
    });

    test('reader and writer views share one repository object', () {
      final repository = sl<TransactionRepository>();

      expect(sl<TransactionReader>(), same(repository));
      expect(sl<TransactionWriter>(), same(repository));
      expect(sl<CategoryReader>(), same(sl<CategoryRepository>()));
      expect(sl<BudgetReader>(), same(sl<BudgetRepository>()));
    });

    test('use cases are shared, cubits are new on every request', () {
      expect(sl<SaveTransaction>(), same(sl<SaveTransaction>()));
      expect(sl<WatchMonthlyReport>(), same(sl<WatchMonthlyReport>()));
      expect(sl<DashboardCubit>(), isNot(same(sl<DashboardCubit>())));
      expect(
        sl<TransactionFormCubit>(),
        isNot(same(sl<TransactionFormCubit>())),
      );
    });
  });

  group('with test doubles', () {
    late GetIt sl;

    setUp(() => sl = GetIt.asNewInstance());
    tearDown(() => sl.reset());

    test('the application stages run on in-memory storage', () async {
      final storage = registerInMemoryStorage(sl);
      registerApplication(sl, locale: 'en_US');
      final categoryId = await storage.categories.save(aCategory());

      await sl<SaveTransaction>()(anInput(categoryId: categoryId));

      expect(sl<TransactionReader>(), same(storage.transactions));
      expect(await storage.transactions.getById(1), isNotNull);
    });

    test('a replaced clock reaches the rules and cubits', () async {
      final storage = registerInMemoryStorage(sl);
      registerApplication(
        sl,
        locale: 'en_US',
        clock: FixedClock(DateTime(2030, 1, 2, 3)),
      );
      final categoryId = await storage.categories.save(aCategory());

      expect(
        sl<TransactionFormCubit>().state.latestAllowedDate,
        DateTime(2030, 1, 2),
      );
      // 2030 is "today" for the rules, so a 2029 date is accepted.
      await sl<SaveTransaction>()(
        anInput(categoryId: categoryId, transactionDate: DateTime(2029, 6, 1)),
      );
    });

    test('the in-memory doubles keep the archive-when-used rule', () async {
      final storage = registerInMemoryStorage(sl);
      registerApplication(sl, locale: 'en_US');
      final used = await storage.categories.save(aCategory(name: 'Used'));
      final budgeted = await storage.categories.save(
        aCategory(name: 'Budgeted'),
      );
      final unused = await storage.categories.save(aCategory(name: 'Unused'));
      await storage.transactions.save(aTransaction(categoryId: used));
      await storage.budgets.upsert(aBudget(categoryId: budgeted));
      final delete = sl<DeleteCategory>();

      // Before the fix the doubles answered "never in use", so these were
      // hard-deleted in tests but archived in the app.
      expect(await delete(used), CategoryDeletionResult.archived);
      expect(await delete(budgeted), CategoryDeletionResult.archived);
      expect(await delete(unused), CategoryDeletionResult.deleted);
    });

    test('replaced usage checkers decide what DeleteCategory does', () async {
      final checker = _MockUsageChecker();
      when(() => checker.isCategoryInUse(any())).thenAnswer((_) async => true);
      final storage = registerInMemoryStorage(sl, usageCheckers: [checker]);
      registerApplication(sl, locale: 'en_US');
      final id = await storage.categories.save(aCategory());

      expect(await sl<DeleteCategory>()(id), CategoryDeletionResult.archived);
    });
  });

  group('initializeApp', () {
    late Isar isar;
    late GetIt sl;

    setUp(() async {
      isar = await openTestIsar();
      sl = GetIt.asNewInstance();
    });

    tearDown(() async {
      await sl.reset();
      await closeTestIsar(isar);
    });

    test('wires everything, seeds categories and returns the app', () async {
      final app = await initializeApp(sl, database: isar, locale: 'en_US');

      expect(app, isA<FinanceApp>());
      final categories = await sl<CategoryReader>().watchAll().first;
      expect(categories, hasLength(CategorySeeder.defaults.length));
    });

    test('a second start on the same database does not seed again', () async {
      await initializeApp(sl, database: isar, locale: 'en_US');
      await sl.reset();

      await initializeApp(sl, database: isar, locale: 'en_US');

      final categories = await sl<CategoryReader>().watchAll().first;
      expect(categories, hasLength(CategorySeeder.defaults.length));
    });
  });

  testWidgets('the real app starts and renders on a real database', (
    tester,
  ) async {
    final sl = GetIt.asNewInstance();
    late Isar isar;
    final app = await tester.runAsync(() async {
      isar = await openTestIsar();
      return initializeApp(
        sl,
        database: isar,
        locale: 'en_US',
        clock: FixedClock(DateTime(2026, 3, 15, 12)),
      );
    });

    await tester.pumpWidget(app!);
    // Isar answers on a real background thread, outside the fake clock.
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump();
    }

    expect(find.text('March 2026'), findsOneWidget);
    expect(find.text('Nothing to show yet'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    await tester.runAsync(() async {
      await sl.reset();
      await closeTestIsar(isar);
    });
  });
}
