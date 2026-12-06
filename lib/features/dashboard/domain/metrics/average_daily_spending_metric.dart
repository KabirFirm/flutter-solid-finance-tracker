import '../../../../core/domain/clock.dart';
import '../../../../core/domain/money.dart';
import '../../../../core/domain/year_month.dart';
import '../../../transactions/domain/calculators/income_expense_calculator.dart';
import '../entities/metric_value.dart';
import '../entities/report_data.dart';
import 'report_metric.dart';

/// Expenses divided by the days counted so far: the whole month for past
/// months, up to and including today for the current month.
class AverageDailySpendingMetric implements ReportMetric {
  const AverageDailySpendingMetric(
    this._clock, [
    this._calculator = const IncomeExpenseCalculator(),
  ]);

  final Clock _clock;
  final IncomeExpenseCalculator _calculator;

  @override
  String get label => 'Average per day';

  @override
  MetricValue evaluate(ReportData data) {
    final days = _daysElapsed(data.month, _clock.now());
    if (days == 0) return const MetricValue.notAvailable('Month not started');
    final expense = _calculator.totals(data.transactions).expense;
    return MetricValue.money(Money(expense.minorUnits ~/ days));
  }

  static int _daysElapsed(YearMonth month, DateTime now) {
    final today = YearMonth.fromDate(now);
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final comparison = month.compareTo(today);
    if (comparison < 0) return daysInMonth;
    if (comparison > 0) return 0;
    return now.day;
  }
}
