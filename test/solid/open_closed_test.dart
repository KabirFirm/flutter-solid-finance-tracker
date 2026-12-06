import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:personal_finance_management/app/di/injection.dart';
import 'package:personal_finance_management/core/domain/app_exception.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/features/dashboard/domain/entities/metric_value.dart';
import 'package:personal_finance_management/features/dashboard/domain/entities/report_data.dart';
import 'package:personal_finance_management/features/dashboard/domain/metrics/report_metric.dart';
import 'package:personal_finance_management/features/dashboard/domain/usecases/watch_monthly_report.dart';
import 'package:personal_finance_management/features/dashboard/presentation/widgets/metric_tiles.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_entity.dart';
import 'package:personal_finance_management/features/transactions/domain/usecases/save_transaction.dart';
import 'package:personal_finance_management/features/transactions/domain/validation/transaction_fields.dart';
import 'package:personal_finance_management/features/transactions/domain/validation/transaction_rule.dart';
import 'package:personal_finance_management/features/transactions/domain/validation/transaction_validator.dart';

import '../helpers/fixed_clock.dart';
import '../helpers/page_harness.dart';
import '../helpers/test_data.dart';
import '../helpers/test_injection.dart';

/// A metric written only for this test: the "new strategy". Nothing in
/// `lib/` knows about it.
class _LargestExpenseMetric implements ReportMetric {
  const _LargestExpenseMetric();

  @override
  String get label => 'Largest expense';

  @override
  MetricValue evaluate(ReportData data) {
    final amounts = [
      for (final t in data.transactions)
        if (t.signedAmount.isNegative) t.amount,
    ];
    if (amounts.isEmpty) return const MetricValue.notAvailable('No expenses');
    return MetricValue.money(amounts.reduce((a, b) => a > b ? a : b));
  }
}

/// A validation rule written only for this test.
class _NoRoundAmountsRule implements TransactionRule {
  const _NoRoundAmountsRule();

  @override
  Future<ValidationIssue?> check(TransactionEntity transaction) async =>
      transaction.amount.minorUnits % 10000 == 0
      ? const ValidationIssue(
          field: TransactionFields.amount,
          message: 'Round amounts need a receipt.',
        )
      : null;
}

/// Adding a strategy (a report metric, a validation rule) must not require
/// changing existing code: only the registration list in the composition
/// root.
void main() {
  test(
    'a new validation rule is enforced by the unchanged SaveTransaction',
    () async {
      final sl = GetIt.asNewInstance();
      final storage = registerInMemoryStorage(sl);
      registerApplication(
        sl,
        locale: 'en_US',
        clock: FixedClock(DateTime(2026, 3, 31)),
      );
      sl
        ..allowReassignment = true
        ..registerSingleton<TransactionValidator>(
          const TransactionValidator([_NoRoundAmountsRule()]),
        );
      final category = await storage.categories.save(aCategory());
      final save = sl<SaveTransaction>();

      await expectLater(
        save(anInput(categoryId: category, amountMinor: 20000)),
        throwsA(
          isA<ValidationException>().having(
            (e) => e.messageFor(TransactionFields.amount),
            'amount',
            'Round amounts need a receipt.',
          ),
        ),
      );
      expect(await save(anInput(categoryId: category, amountMinor: 1999)), 1);
      await sl.reset();
    },
  );

  test('a new metric added to the registration list reaches the report '
      'through the unchanged workflow', () async {
    final sl = GetIt.asNewInstance();
    final storage = registerInMemoryStorage(sl);
    registerApplication(
      sl,
      locale: 'en_US',
      clock: FixedClock(DateTime(2026, 3, 31)),
    );
    // The only change a real metric needs: one more entry in the list.
    sl
      ..allowReassignment = true
      ..registerSingleton<List<ReportMetric>>([
        ...sl<List<ReportMetric>>(),
        const _LargestExpenseMetric(),
      ]);
    final category = await storage.categories.save(aCategory());
    for (final minor in [1200, 5400, 300]) {
      await sl<SaveTransaction>()(
        anInput(categoryId: category, amountMinor: minor),
      );
    }

    final report = await sl<WatchMonthlyReport>()(march2026).first;

    expect(report.metrics.map((m) => m.label), contains('Largest expense'));
    expect(report.metrics.last.value, const MetricValue.money(Money(5400)));
    await sl.reset();
  });

  testWidgets('the overview tiles keep their width however many metrics '
      'are registered', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await pumpPage(
      tester,
      Scaffold(
        body: ListView(
          children: [
            MetricTiles(
              metrics: [
                for (var i = 0; i < 7; i++)
                  MetricResult(
                    label: 'Metric $i',
                    value: const MetricValue.count(1),
                  ),
              ],
            ),
          ],
        ),
      ),
      providers: [],
    );

    for (var i = 0; i < 7; i++) {
      expect(
        tester.getSize(find.text('Metric $i')).width,
        greaterThanOrEqualTo(48.0),
        reason: 'before the fix, 7 tiles shared one row: 42 px each',
      );
    }
    expect(tester.takeException(), isNull);
  });
}
