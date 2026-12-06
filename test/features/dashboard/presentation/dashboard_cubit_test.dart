import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:personal_finance_management/core/domain/app_exception.dart';
import 'package:personal_finance_management/core/domain/year_month.dart';
import 'package:personal_finance_management/features/dashboard/domain/entities/monthly_report.dart';
import 'package:personal_finance_management/features/dashboard/domain/usecases/watch_monthly_report.dart';
import 'package:personal_finance_management/features/dashboard/domain/usecases/watch_monthly_trend.dart';
import 'package:personal_finance_management/features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:personal_finance_management/features/dashboard/presentation/cubit/dashboard_state.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_totals.dart';

class _MockWatchReport extends Mock implements WatchMonthlyReport {}

class _MockWatchTrend extends Mock implements WatchMonthlyTrend {}

void main() {
  const march = YearMonth(year: 2026, month: 3);
  const report = MonthlyReport(
    month: march,
    totals: TransactionTotals.empty,
    expensesByCategory: [],
    metrics: [],
  );
  late _MockWatchReport watchReport;
  late _MockWatchTrend watchTrend;

  setUp(() {
    watchReport = _MockWatchReport();
    watchTrend = _MockWatchTrend();
    when(() => watchTrend(march)).thenAnswer((_) => Stream.value(const []));
  });

  blocTest<DashboardCubit, DashboardState>(
    'combines the report and the trend',
    setUp: () =>
        when(() => watchReport(march)).thenAnswer((_) => Stream.value(report)),
    build: () => DashboardCubit(watchReport, watchTrend),
    act: (cubit) => cubit.watchMonth(march),
    expect: () => [const DashboardState.loaded(report: report, trend: [])],
  );

  blocTest<DashboardCubit, DashboardState>(
    'shows a storage failure',
    setUp: () => when(() => watchReport(march)).thenAnswer(
      (_) => Stream.error(
        const StorageException('Could not access local storage.'),
      ),
    ),
    build: () => DashboardCubit(watchReport, watchTrend),
    act: (cubit) => cubit.watchMonth(march),
    expect: () => [
      const DashboardState.failure('Could not access local storage.'),
    ],
  );
}
