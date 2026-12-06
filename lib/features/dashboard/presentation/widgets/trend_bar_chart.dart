import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../core/domain/money.dart';
import '../../../../core/presentation/finance_colors.dart';
import '../../../../core/presentation/money_formatter.dart';
import '../../domain/entities/monthly_report.dart';

/// Income and expenses side by side for recent months.
class TrendBarChart extends StatelessWidget {
  const TrendBarChart({super.key, required this.trend});

  final List<MonthlyTrendPoint> trend;

  @override
  Widget build(BuildContext context) {
    final formatter = context.read<MoneyFormatter>();
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final monthFormat = DateFormat.MMM();
    final highest = trend.fold<double>(
      0,
      (value, point) => math.max(
        value,
        math.max(point.totals.income.major, point.totals.expense.major),
      ),
    );
    final maxY = highest == 0 ? 100.0 : highest * 1.15;

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Last ${trend.length} months',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _Legend(color: colors.income, label: 'Income'),
                const SizedBox(width: 16),
                _Legend(color: colors.expense, label: 'Expenses'),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 220,
              child: BarChart(
                BarChartData(
                  maxY: maxY,
                  alignment: BarChartAlignment.spaceAround,
                  borderData: FlBorderData(show: false),
                  gridData: FlGridData(
                    drawVerticalLine: false,
                    horizontalInterval: maxY / 4,
                    getDrawingHorizontalLine: (_) =>
                        FlLine(color: colors.outlineVariant, strokeWidth: 1),
                  ),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(),
                    rightTitles: const AxisTitles(),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 48,
                        interval: maxY / 4,
                        getTitlesWidget: (value, meta) => SideTitleWidget(
                          meta: meta,
                          child: Text(
                            formatter.formatCompact(
                              Money((value * Money.minorUnitsPerMajor).round()),
                            ),
                            style: theme.textTheme.labelSmall,
                          ),
                        ),
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) => SideTitleWidget(
                          meta: meta,
                          child: Text(
                            monthFormat.format(
                              trend[value.toInt()].month.start,
                            ),
                            style: theme.textTheme.labelSmall,
                          ),
                        ),
                      ),
                    ),
                  ),
                  barTouchData: BarTouchData(
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipColor: (_) => colors.inverseSurface,
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        final totals = trend[groupIndex].totals;
                        final amount = rodIndex == 0
                            ? totals.income
                            : totals.expense;
                        return BarTooltipItem(
                          formatter.format(amount),
                          TextStyle(color: colors.onInverseSurface),
                        );
                      },
                    ),
                  ),
                  barGroups: [
                    for (final (index, point) in trend.indexed)
                      BarChartGroupData(
                        x: index,
                        barsSpace: 4,
                        barRods: [
                          _rod(point.totals.income.major, colors.income),
                          _rod(point.totals.expense.major, colors.expense),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static BarChartRodData _rod(double value, Color color) => BarChartRodData(
    toY: value,
    color: color,
    width: 10,
    borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
  );
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(3),
        ),
      ),
      const SizedBox(width: 6),
      Text(label, style: Theme.of(context).textTheme.labelMedium),
    ],
  );
}
