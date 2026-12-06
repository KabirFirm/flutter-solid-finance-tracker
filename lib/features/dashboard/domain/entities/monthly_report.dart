import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/money.dart';
import '../../../../core/domain/year_month.dart';
import '../../../categories/domain/entities/category.dart';
import '../../../transactions/domain/entities/transaction_totals.dart';

part 'monthly_report.freezed.dart';

/// Everything the dashboard shows about one month.
@freezed
abstract class MonthlyReport with _$MonthlyReport {
  const factory MonthlyReport({
    required YearMonth month,
    required TransactionTotals totals,

    /// Largest first.
    required List<CategorySpending> spending,
  }) = _MonthlyReport;
}

/// How much went to one category, and its share of all expenses.
@freezed
abstract class CategorySpending with _$CategorySpending {
  const factory CategorySpending({
    required Category category,
    required Money amount,
    required double share,
  }) = _CategorySpending;
}

/// Totals for one month in the trend chart.
@freezed
abstract class MonthlyTrendPoint with _$MonthlyTrendPoint {
  const factory MonthlyTrendPoint({
    required YearMonth month,
    required TransactionTotals totals,
  }) = _MonthlyTrendPoint;
}
