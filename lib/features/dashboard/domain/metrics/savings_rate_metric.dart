import '../../../transactions/domain/calculators/income_expense_calculator.dart';
import '../entities/metric_value.dart';
import '../entities/report_data.dart';
import 'report_metric.dart';

/// Share of income kept: (income - expenses) / income.
class SavingsRateMetric implements ReportMetric {
  const SavingsRateMetric([this._calculator = const IncomeExpenseCalculator()]);

  final IncomeExpenseCalculator _calculator;

  @override
  String get label => 'Savings rate';

  @override
  MetricValue evaluate(ReportData data) {
    final totals = _calculator.totals(data.transactions);
    if (!totals.income.isPositive) {
      return const MetricValue.notAvailable('No income this month');
    }
    return MetricValue.ratio(totals.balance.ratioOf(totals.income));
  }
}
