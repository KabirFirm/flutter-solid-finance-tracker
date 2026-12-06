import '../../../../core/domain/date_range.dart';
import '../../../../core/domain/year_month.dart';
import '../../../transactions/domain/repositories/transaction_repository.dart';
import '../../../transactions/domain/services/transaction_aggregator.dart';
import '../entities/monthly_report.dart';

/// Live income and expense totals for the [months] months ending with
/// (and including) the given month, oldest first.
class WatchMonthlyTrend {
  WatchMonthlyTrend(
    this._transactions, [
    this._aggregator = const TransactionAggregator(),
  ]);

  final TransactionReader _transactions;
  final TransactionAggregator _aggregator;

  Stream<List<MonthlyTrendPoint>> call(YearMonth lastMonth, {int months = 6}) {
    assert(months > 0, 'months must be positive');
    final monthList = [
      for (var offset = months - 1; offset >= 0; offset--)
        lastMonth.addMonths(-offset),
    ];
    final range = DateRange(start: monthList.first.start, end: lastMonth.end);
    return _transactions.watchInRange(range).map((transactions) {
      final totals = _aggregator.totalsByMonth(transactions, monthList);
      return [
        for (final month in monthList)
          MonthlyTrendPoint(month: month, totals: totals[month]!),
      ];
    });
  }
}
