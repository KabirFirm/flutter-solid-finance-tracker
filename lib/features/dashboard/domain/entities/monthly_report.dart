import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/year_month.dart';
import '../../../transactions/domain/entities/categorized_transaction.dart';
import '../../../transactions/domain/entities/category_expense.dart';
import '../../../transactions/domain/entities/transaction_totals.dart';
import 'metric_value.dart';

part 'monthly_report.freezed.dart';

/// Everything the overview shows about one month.
@freezed
abstract class MonthlyReport with _$MonthlyReport {
  const factory MonthlyReport({
    required YearMonth month,
    required TransactionTotals totals,

    /// Largest first.
    required List<CategoryExpense> expensesByCategory,

    /// One result per registered metric, in registration order.
    required List<MetricResult> metrics,

    /// The month's latest transactions, newest first, at most
    /// `WatchMonthlyReport.recentCount`.
    @Default([]) List<CategorizedTransaction> recent,
  }) = _MonthlyReport;
}

/// Totals for one month in the trend chart.
@freezed
abstract class MonthlyTrendPoint with _$MonthlyTrendPoint {
  const factory MonthlyTrendPoint({
    required YearMonth month,
    required TransactionTotals totals,
  }) = _MonthlyTrendPoint;
}
