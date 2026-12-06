import '../../../budgets/domain/calculators/budget_utilization_calculator.dart';
import '../../../transactions/domain/calculators/category_expense_calculator.dart';
import '../entities/metric_value.dart';
import '../entities/report_data.dart';
import 'report_metric.dart';

/// How many of the month's budgets have been exceeded.
class BudgetsOverLimitMetric implements ReportMetric {
  const BudgetsOverLimitMetric({
    this._utilization = const BudgetUtilizationCalculator(),
    this._expenses = const CategoryExpenseCalculator(),
  });

  final BudgetUtilizationCalculator _utilization;
  final CategoryExpenseCalculator _expenses;

  @override
  String get label => 'Budgets over limit';

  @override
  MetricValue evaluate(ReportData data) {
    final progress = _utilization.calculate(
      budgets: data.budgets,
      categoriesById: data.categoriesById,
      spentByCategory: _expenses.totalsByCategory(data.transactions),
    );
    if (progress.isEmpty) {
      return const MetricValue.notAvailable('No budgets set');
    }
    return MetricValue.count(progress.where((p) => p.isOverBudget).length);
  }
}
