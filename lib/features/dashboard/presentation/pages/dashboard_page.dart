import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes.dart';
import '../../../../core/domain/year_month.dart';
import '../../../../core/presentation/selected_month_cubit.dart';
import '../../../../core/presentation/widgets/empty_state.dart';
import '../../../../core/presentation/widgets/failure_view.dart';
import '../../../../core/presentation/widgets/month_switcher.dart';
import '../cubit/dashboard_cubit.dart';
import '../cubit/dashboard_state.dart';
import '../widgets/metric_tiles.dart';
import '../widgets/recent_transactions.dart';
import '../widgets/spending_pie_chart.dart';
import '../widgets/summary_cards.dart';
import '../widgets/trend_bar_chart.dart';

/// Each section is a separate widget, so a new card is added to the list
/// without touching the others.
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SelectedMonthCubit, YearMonth>(
      listener: (context, month) =>
          context.read<DashboardCubit>().watchMonth(month),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Overview'),
          bottom: const MonthSwitcher(),
        ),
        floatingActionButton: FloatingActionButton(
          heroTag: null,
          tooltip: 'Add transaction',
          onPressed: () => context.push(AppRoutes.newTransaction),
          child: const Icon(Icons.add),
        ),
        body: BlocBuilder<DashboardCubit, DashboardState>(
          builder: (context, state) => switch (state) {
            DashboardLoading() => const Center(
              child: CircularProgressIndicator(),
            ),
            DashboardFailure(:final message) => FailureView(message),
            DashboardEmpty() => const EmptyState(
              icon: Icons.insights_outlined,
              title: 'Nothing to show yet',
              message:
                  'Add your first transaction and your overview '
                  'appears here.',
            ),
            DashboardLoaded(:final report, :final trend) => ListView(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 96),
              children: [
                SummaryCards(totals: report.totals),
                MetricTiles(metrics: report.metrics),
                SpendingPieChart(spending: report.expensesByCategory),
                RecentTransactions(items: report.recent),
                TrendBarChart(trend: trend),
              ],
            ),
          },
        ),
      ),
    );
  }
}
