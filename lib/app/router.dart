import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import '../core/presentation/selected_month_cubit.dart';
import '../features/budgets/presentation/cubit/budgets_cubit.dart';
import '../features/budgets/presentation/pages/budgets_page.dart';
import '../features/categories/presentation/cubit/categories_cubit.dart';
import '../features/categories/presentation/pages/categories_page.dart';
import '../features/dashboard/presentation/cubit/dashboard_cubit.dart';
import '../features/dashboard/presentation/pages/dashboard_page.dart';
import '../features/transactions/presentation/cubit/transaction_details_cubit.dart';
import '../features/transactions/presentation/cubit/transaction_form_cubit.dart';
import '../features/transactions/presentation/cubit/transaction_list_cubit.dart';
import '../features/transactions/presentation/pages/transaction_details_page.dart';
import '../features/transactions/presentation/pages/transaction_form_page.dart';
import '../features/transactions/presentation/pages/transactions_page.dart';
import 'app_shell.dart';
import 'routes.dart';

/// Builds the router. Route builders are where cubits are created from the
/// service locator; pages below them only see `context.read`.
GoRouter buildRouter(GetIt sl) {
  final rootNavigatorKey = GlobalKey<NavigatorState>();

  int transactionIdOf(GoRouterState state) =>
      int.parse(state.pathParameters['id']!);

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: AppRoutes.dashboard,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.dashboard,
                builder: (context, state) => BlocProvider(
                  create: (context) =>
                      sl<DashboardCubit>()
                        ..watchMonth(context.read<SelectedMonthCubit>().state),
                  child: const DashboardPage(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.transactions,
                builder: (context, state) => BlocProvider(
                  create: (context) =>
                      sl<TransactionListCubit>()
                        ..watchMonth(context.read<SelectedMonthCubit>().state),
                  child: const TransactionsPage(),
                ),
                routes: [
                  // Full-screen forms sit above the bottom navigation.
                  GoRoute(
                    path: 'new',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) => BlocProvider(
                      create: (_) => sl<TransactionFormCubit>()..load(),
                      child: const TransactionFormPage(),
                    ),
                  ),
                  GoRoute(
                    path: ':id/edit',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) => BlocProvider(
                      create: (_) =>
                          sl<TransactionFormCubit>()
                            ..load(id: transactionIdOf(state)),
                      child: const TransactionFormPage(),
                    ),
                  ),
                  GoRoute(
                    path: ':id',
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) => BlocProvider(
                      create: (_) =>
                          sl<TransactionDetailsCubit>()
                            ..load(transactionIdOf(state)),
                      child: TransactionDetailsPage(id: transactionIdOf(state)),
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.budgets,
                builder: (context, state) => BlocProvider(
                  create: (context) =>
                      sl<BudgetsCubit>()
                        ..watchMonth(context.read<SelectedMonthCubit>().state),
                  child: const BudgetsPage(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.categories,
                builder: (context, state) => BlocProvider(
                  create: (_) => sl<CategoriesCubit>()..watch(),
                  child: const CategoriesPage(),
                ),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
