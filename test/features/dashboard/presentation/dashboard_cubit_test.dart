import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:personal_finance_management/core/domain/app_exception.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/year_month.dart';
import 'package:personal_finance_management/features/dashboard/domain/entities/monthly_report.dart';
import 'package:personal_finance_management/features/dashboard/domain/usecases/watch_monthly_report.dart';
import 'package:personal_finance_management/features/dashboard/domain/usecases/watch_monthly_trend.dart';
import 'package:personal_finance_management/features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:personal_finance_management/features/dashboard/presentation/cubit/dashboard_state.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_totals.dart';

import '../../../helpers/test_data.dart';

class _MockWatchReport extends Mock implements WatchMonthlyReport {}

class _MockWatchTrend extends Mock implements WatchMonthlyTrend {}

MonthlyReport _report(YearMonth month, {int expenseMinor = 0}) => MonthlyReport(
  month: month,
  totals: TransactionTotals(expense: Money(expenseMinor)),
  expensesByCategory: const [],
  metrics: const [],
);

List<MonthlyTrendPoint> _trend({int lastMonthExpense = 0}) => [
  MonthlyTrendPoint(
    month: march2026.previous(),
    totals: TransactionTotals.empty,
  ),
  MonthlyTrendPoint(
    month: march2026,
    totals: TransactionTotals(expense: Money(lastMonthExpense)),
  ),
];

void main() {
  late _MockWatchReport watchReport;
  late _MockWatchTrend watchTrend;

  setUpAll(() => registerFallbackValue(march2026));

  setUp(() {
    watchReport = _MockWatchReport();
    watchTrend = _MockWatchTrend();
    when(() => watchReport(any())).thenAnswer(
      (i) => Stream.value(_report(i.positionalArguments.first as YearMonth)),
    );
    when(() => watchTrend(any())).thenAnswer((_) => Stream.value(_trend()));
  });

  DashboardCubit build() => DashboardCubit(watchReport, watchTrend);

  test('starts loading', () {
    expect(build().state, const DashboardState.loading());
  });

  blocTest<DashboardCubit, DashboardState>(
    'no data in the whole trend is the empty state',
    build: build,
    act: (cubit) => cubit.watchMonth(march2026),
    expect: () => [const DashboardState.empty()],
  );

  blocTest<DashboardCubit, DashboardState>(
    'any data combines the report and the trend',
    setUp: () =>
        when(() => watchTrend(march2026))
            .thenAnswer((_) => Stream.value(_trend(lastMonthExpense: 500))),
    build: build,
    act: (cubit) => cubit.watchMonth(march2026),
    expect: () => [
      DashboardState.loaded(
        report: _report(march2026),
        trend: _trend(lastMonthExpense: 500),
      ),
    ],
  );

  blocTest<DashboardCubit, DashboardState>(
    'a storage failure becomes the failure state',
    setUp: () => when(
      () => watchReport(march2026),
    ).thenAnswer((_) => Stream.error(const StorageException('Disk is full.'))),
    build: build,
    act: (cubit) => cubit.watchMonth(march2026),
    expect: () => [const DashboardState.failure('Disk is full.')],
  );

  blocTest<DashboardCubit, DashboardState>(
    'asking for the month already shown does not reload',
    build: build,
    act: (cubit) => cubit
      ..watchMonth(march2026)
      ..watchMonth(march2026),
    verify: (_) {
      verify(() => watchReport(march2026)).called(1);
      verify(() => watchTrend(march2026)).called(1);
    },
  );

  blocTest<DashboardCubit, DashboardState>(
    'switching month follows the new month only',
    setUp: () =>
        when(() => watchTrend(any()))
            .thenAnswer((_) => Stream.value(_trend(lastMonthExpense: 1))),
    build: build,
    act: (cubit) async {
      cubit.watchMonth(march2026);
      await pumpEventQueue();
      cubit.watchMonth(march2026.next());
    },
    verify: (cubit) =>
        expect((cubit.state as DashboardLoaded).report.month, march2026.next()),
  );
}
