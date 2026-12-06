import '../entities/metric_value.dart';
import '../entities/report_data.dart';

/// One figure shown on the overview, such as the savings rate.
///
/// This is the extension point for reporting: a new figure is a new class
/// registered in the DI list. `WatchMonthlyReport` and the overview screen
/// render whatever metrics they are given and never change.
abstract interface class ReportMetric {
  String get label;

  MetricValue evaluate(ReportData data);
}
