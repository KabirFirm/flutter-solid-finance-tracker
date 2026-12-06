import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes.dart';
import '../../../transactions/domain/entities/categorized_transaction.dart';
import '../../../transactions/presentation/widgets/transaction_tile.dart';

/// The month's latest transactions, each opening its details.
class RecentTransactions extends StatelessWidget {
  const RecentTransactions({super.key, required this.items});

  final List<CategorizedTransaction> items;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 8, 0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Recent transactions',
                      style: textTheme.titleMedium,
                    ),
                  ),
                  TextButton(
                    onPressed: () => context.go(AppRoutes.transactions),
                    child: const Text('See all'),
                  ),
                ],
              ),
            ),
            if (items.isEmpty)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'No transactions this month.',
                  style: textTheme.bodyMedium,
                ),
              )
            else
              for (final item in items)
                TransactionTile(
                  item: item,
                  onTap: () => context.push(
                    AppRoutes.transactionDetails(item.transaction.id!),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
