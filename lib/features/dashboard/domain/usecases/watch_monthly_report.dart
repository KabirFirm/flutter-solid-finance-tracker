import '../../../../core/domain/combine_latest.dart';
import '../../../../core/domain/year_month.dart';
import '../../../budgets/domain/repositories/budget_repository.dart';
import '../../../categories/domain/repositories/category_repository.dart';
import '../../../transactions/domain/calculators/category_expense_calculator.dart';
import '../../../transactions/domain/calculators/income_expense_calculator.dart';
import '../../../transactions/domain/entities/categorized_transaction.dart';
import '../../../transactions/domain/entities/transaction_filter.dart';
import '../../../transactions/domain/repositories/transaction_repository.dart';
import '../entities/metric_value.dart';
import '../entities/monthly_report.dart';
import '../entities/report_data.dart';
import '../metrics/report_metric.dart';

/// Live report for one month: totals, spending by category, every
/// registered [ReportMetric] and the latest transactions.
///
/// Reads only: it depends on the reader side of each repository.
class WatchMonthlyReport {
  WatchMonthlyReport(
    this._transactions,
    this._categories,
    this._budgets,
    this._metrics, {
    this._totals = const IncomeExpenseCalculator(),
    this._expenses = const CategoryExpenseCalculator(),
  });

  final TransactionReader _transactions;
  final CategoryReader _categories;
  final BudgetReader _budgets;
  final List<ReportMetric> _metrics;
  final IncomeExpenseCalculator _totals;
  final CategoryExpenseCalculator _expenses;

  static const recentCount = 5;

  Stream<MonthlyReport> call(YearMonth month) => combineLatest3(
    _transactions.watch(TransactionFilter.month(month)),
    _categories.watchAll(includeArchived: true),
    _budgets.watchForMonth(month),
    (transactions, categories, budgets) {
      final data = ReportData(
        month: month,
        transactions: transactions,
        categoriesById: {for (final c in categories) c.id!: c},
        budgets: budgets,
      );
      return MonthlyReport(
        month: month,
        totals: _totals.totals(transactions),
        expensesByCategory: _expenses.breakdown(
          transactions,
          data.categoriesById,
        ),
        metrics: [
          for (final metric in _metrics)
            MetricResult(label: metric.label, value: metric.evaluate(data)),
        ],
        // Repositories return transactions newest first.
        recent: [
          for (final transaction in transactions.take(recentCount))
            CategorizedTransaction(
              transaction: transaction,
              category: data.categoriesById[transaction.categoryId],
            ),
        ],
      );
    },
  );
}
