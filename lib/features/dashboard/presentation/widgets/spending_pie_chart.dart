import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/money_formatter.dart';
import '../../../../core/presentation/widgets/category_avatar.dart';
import '../../../transactions/domain/entities/category_expense.dart';

/// Share of the month's expenses per category, with a legend.
class SpendingPieChart extends StatelessWidget {
  const SpendingPieChart({super.key, required this.spending});

  final List<CategoryExpense> spending;

  @override
  Widget build(BuildContext context) {
    final formatter = context.read<MoneyFormatter>();
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Spending by category', style: theme.textTheme.titleMedium),
            const SizedBox(height: 16),
            if (spending.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Center(child: Text('No expenses this month')),
              )
            else ...[
              SizedBox(
                height: 200,
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 2,
                    centerSpaceRadius: 48,
                    sections: [
                      for (final item in spending)
                        PieChartSectionData(
                          value: item.amount.major,
                          color: Color(item.category.colorValue),
                          radius: 48,
                          showTitle: item.share >= 0.08,
                          title: '${(item.share * 100).round()}%',
                          titleStyle: theme.textTheme.labelSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              for (final item in spending)
                ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: CategoryAvatar(
                    iconKey: item.category.iconKey,
                    colorValue: item.category.colorValue,
                    radius: 14,
                  ),
                  title: Text(item.category.name),
                  trailing: Text(
                    '${formatter.format(item.amount)}  '
                    '${(item.share * 100).toStringAsFixed(0)}%',
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
