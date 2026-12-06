import 'package:get_it/get_it.dart';

import '../../../features/dashboard/domain/metrics/average_daily_spending_metric.dart';
import '../../../features/dashboard/domain/metrics/budgets_over_limit_metric.dart';
import '../../../features/dashboard/domain/metrics/report_metric.dart';
import '../../../features/dashboard/domain/metrics/savings_rate_metric.dart';
import '../../../features/dashboard/domain/usecases/watch_monthly_report.dart';
import '../../../features/dashboard/domain/usecases/watch_monthly_trend.dart';
import '../../../features/dashboard/presentation/cubit/dashboard_cubit.dart';

/// The overview reads other features' data, so it has no storage step.
abstract final class DashboardModule {
  /// Step 4. Add a metric to the list and the overview shows it.
  static void registerDomain(GetIt sl) => sl
    ..registerLazySingleton<List<ReportMetric>>(
      () => [
        const SavingsRateMetric(),
        AverageDailySpendingMetric(sl()),
        const BudgetsOverLimitMetric(),
      ],
    )
    ..registerLazySingleton(() => WatchMonthlyReport(sl(), sl(), sl(), sl()))
    ..registerLazySingleton(() => WatchMonthlyTrend(sl()));

  /// Step 5.
  static void registerPresentation(GetIt sl) =>
      sl.registerFactory(() => DashboardCubit(sl(), sl()));
}
