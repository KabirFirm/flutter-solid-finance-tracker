import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/finance_colors.dart';
import '../../../../core/presentation/money_formatter.dart';
import '../../../transactions/domain/entities/transaction_totals.dart';

class SummaryCards extends StatelessWidget {
  const SummaryCards({super.key, required this.totals});

  final TransactionTotals totals;

  @override
  Widget build(BuildContext context) {
    final formatter = context.read<MoneyFormatter>();
    final colors = Theme.of(context).colorScheme;
    return Column(
      children: [
        _SummaryCard(
          label: 'Balance',
          value: formatter.formatSigned(totals.balance),
          color: colors.primary,
          icon: Icons.account_balance_wallet_outlined,
          large: true,
        ),
        Row(
          children: [
            Expanded(
              child: _SummaryCard(
                label: 'Income',
                value: formatter.format(totals.income),
                color: colors.income,
                icon: Icons.arrow_downward,
              ),
            ),
            Expanded(
              child: _SummaryCard(
                label: 'Expenses',
                value: formatter.format(totals.expense),
                color: colors.expense,
                icon: Icons.arrow_upward,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
    this.large = false,
  });

  final String label;
  final String value;
  final Color color;
  final IconData icon;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: textTheme.labelMedium),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      value,
                      style:
                          (large
                                  ? textTheme.headlineSmall
                                  : textTheme.titleMedium)
                              ?.copyWith(color: color),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
