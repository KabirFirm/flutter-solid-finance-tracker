import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/money.dart';

part 'metric_value.freezed.dart';

/// The result of a [ReportMetric]. Sealed, so the screen handles every kind.
@freezed
sealed class MetricValue with _$MetricValue {
  const factory MetricValue.money(Money amount) = MoneyMetric;

  /// A fraction, e.g. 0.25 for 25%. Can be negative.
  const factory MetricValue.ratio(double value) = RatioMetric;

  const factory MetricValue.count(int value) = CountMetric;

  /// The metric does not apply, e.g. a savings rate with no income.
  const factory MetricValue.notAvailable(String reason) = NotAvailableMetric;
}

/// A metric's label next to its value, ready to display.
@freezed
abstract class MetricResult with _$MetricResult {
  const factory MetricResult({
    required String label,
    required MetricValue value,
  }) = _MetricResult;
}
