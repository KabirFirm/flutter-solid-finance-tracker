import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/monthly_report.dart';

part 'dashboard_state.freezed.dart';

@freezed
sealed class DashboardState with _$DashboardState {
  const factory DashboardState.loading() = DashboardLoading;

  const factory DashboardState.loaded({
    required MonthlyReport report,
    required List<MonthlyTrendPoint> trend,
  }) = DashboardLoaded;

  const factory DashboardState.failure(String message) = DashboardFailure;
}
