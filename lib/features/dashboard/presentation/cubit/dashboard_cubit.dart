import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/domain/combine_latest.dart';
import '../../../../core/domain/year_month.dart';
import '../../../../core/presentation/error_message.dart';
import '../../domain/usecases/watch_monthly_report.dart';
import '../../domain/usecases/watch_monthly_trend.dart';
import 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  DashboardCubit(this._watchReport, this._watchTrend)
    : super(const DashboardState.loading());

  final WatchMonthlyReport _watchReport;
  final WatchMonthlyTrend _watchTrend;
  StreamSubscription<DashboardState>? _subscription;
  YearMonth? _month;

  /// Watches [month]. Asking for the month already shown does nothing.
  void watchMonth(YearMonth month) {
    if (month == _month) return;
    _month = month;
    unawaited(_subscription?.cancel());
    _subscription =
        combineLatest2(
          _watchReport(month),
          _watchTrend(month),
          (report, trend) => trend.every((point) => point.totals.isEmpty)
              ? const DashboardState.empty()
              : DashboardState.loaded(report: report, trend: trend),
        ).listen(
          emit,
          onError: (Object error) =>
              emit(DashboardState.failure(errorMessageOf(error))),
        );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
