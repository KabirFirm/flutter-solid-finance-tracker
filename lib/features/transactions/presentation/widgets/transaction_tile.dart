import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/finance_colors.dart';
import '../../../../core/presentation/money_formatter.dart';
import '../../../../core/presentation/widgets/category_avatar.dart';
import '../../domain/entities/categorized_transaction.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile({super.key, required this.item, this.onTap});

  final CategorizedTransaction item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final transaction = item.transaction;
    final category = item.category;
    final colors = Theme.of(context).colorScheme;
    final description = transaction.description;
    final categoryName = category?.name ?? 'Unknown category';
    return ListTile(
      onTap: onTap,
      leading: CategoryAvatar(
        iconKey: category?.iconKey ?? 'other',
        colorValue: category?.colorValue ?? colors.outline.toARGB32(),
      ),
      title: Text(transaction.title),
      subtitle: Text(
        description == null ? categoryName : '$categoryName · $description',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Text(
        context.read<MoneyFormatter>().formatSigned(transaction.signedAmount),
        style: Theme.of(context).textTheme.titleSmall
            ?.copyWith(color: colors.forType(transaction.type)),
      ),
    );
  }
}
