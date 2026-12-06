import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/core/domain/year_month.dart';
import 'package:personal_finance_management/features/budgets/domain/entities/budget_entity.dart';
import 'package:personal_finance_management/features/dashboard/domain/entities/metric_value.dart';
import 'package:personal_finance_management/features/dashboard/domain/entities/report_data.dart';
import 'package:personal_finance_management/features/dashboard/domain/metrics/average_daily_spending_metric.dart';
import 'package:personal_finance_management/features/dashboard/domain/metrics/budgets_over_limit_metric.dart';
import 'package:personal_finance_management/features/dashboard/domain/metrics/savings_rate_metric.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_entity.dart';

import '../../../helpers/fixed_clock.dart';
import '../../../helpers/test_data.dart';

ReportData _data({
  YearMonth month = march2026,
  List<TransactionEntity> transactions = const [],
  List<BudgetEntity> budgets = const [],
}) => ReportData(
  month: month,
  transactions: transactions,
  categoriesById: {
    1: aCategory(id: 1, name: 'Dining'),
    2: aCategory(id: 2, name: 'Rent'),
  },
  budgets: budgets,
);

void main() {
  final income = aTransaction(
    amountMinor: 400000,
    type: TransactionType.income,
  );
  final spending = aTransaction(amountMinor: 100000, categoryId: 1);

  group('SavingsRateMetric', () {
    const metric = SavingsRateMetric();

    test('is the share of income kept', () {
      expect(
        metric.evaluate(_data(transactions: [income, spending])),
        const MetricValue.ratio(0.75),
      );
    });

    test('is negative when spending exceeds income', () {
      final overspend = aTransaction(amountMinor: 600000);

      expect(
        metric.evaluate(_data(transactions: [income, overspend])),
        const MetricValue.ratio(-0.5),
      );
    });

    test('is not available without income', () {
      expect(
        metric.evaluate(_data(transactions: [spending])),
        isA<NotAvailableMetric>(),
      );
    });
  });

  group('AverageDailySpendingMetric', () {
    MetricValue evaluateOn(DateTime today, YearMonth month) =>
        AverageDailySpendingMetric(FixedClock(today))
            .evaluate(_data(month: month, transactions: [spending]));

    test('divides by the days so far in the current month', () {
      expect(
        evaluateOn(DateTime(2026, 3, 10, 12), march2026),
        const MetricValue.money(Money(10000)),
      );
    });

    test('divides by all days in a past month', () {
      expect(
        evaluateOn(DateTime(2026, 5, 1), march2026),
        const MetricValue.money(Money(100000 ~/ 31)),
      );
    });

    test('is not available for a future month', () {
      expect(
        evaluateOn(DateTime(2026, 2, 20), march2026),
        isA<NotAvailableMetric>(),
      );
    });
  });

  group('BudgetsOverLimitMetric', () {
    const metric = BudgetsOverLimitMetric();

    test('counts exceeded budgets', () {
      final data = _data(
        transactions: [spending],
        budgets: [
          aBudget(categoryId: 1, limitMinor: 50000),
          aBudget(categoryId: 2, limitMinor: 50000),
        ],
      );

      expect(metric.evaluate(data), const MetricValue.count(1));
    });

    test('is not available without budgets', () {
      expect(metric.evaluate(_data()), isA<NotAvailableMetric>());
    });
  });
}
