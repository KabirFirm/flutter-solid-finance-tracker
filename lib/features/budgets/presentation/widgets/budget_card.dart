import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/finance_colors.dart';
import '../../../../core/presentation/money_formatter.dart';
import '../../../../core/presentation/widgets/category_avatar.dart';
import '../../domain/entities/budget_progress.dart';

class BudgetCard extends StatelessWidget {
  const BudgetCard({super.key, required this.progress, this.onTap});

  final BudgetProgress progress;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final formatter = context.read<MoneyFormatter>();
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final over = progress.isOverBudget;
    final remaining = progress.remaining;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CategoryAvatar(
                    iconKey: progress.category.iconKey,
                    colorValue: progress.category.colorValue,
                    radius: 16,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      progress.category.name,
                      style: theme.textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (over)
                    Icon(
                      Icons.warning_amber_rounded,
                      color: colors.expense,
                      semanticLabel: 'Budget exceeded',
                    ),
                ],
              ),
              const SizedBox(height: 12),
              LinearProgressIndicator(
                value: progress.utilization.clamp(0, 1),
                minHeight: 8,
                borderRadius: BorderRadius.circular(4),
                color: over ? colors.expense : colors.primary,
              ),
              const SizedBox(height: 8),
              // Wraps onto two lines on narrow screens or with large text.
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                spacing: 12,
                children: [
                  Text(
                    '${formatter.format(progress.spent)} of '
                    '${formatter.format(progress.limit)}',
                    style: theme.textTheme.bodySmall,
                  ),
                  Text(
                    over
                        ? '${formatter.format(-remaining)} over budget'
                        : '${formatter.format(remaining)} left',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: over ? colors.expense : colors.onSurfaceVariant,
                      fontWeight: over ? FontWeight.w600 : null,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
