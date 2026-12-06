import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/domain/transaction_type.dart';
import '../cubit/transaction_list_cubit.dart';
import '../cubit/transaction_list_state.dart';

/// Type chips and a category menu. Only forwards choices to the cubit.
class TransactionFilterBar extends StatelessWidget {
  const TransactionFilterBar({super.key, required this.state});

  final TransactionListState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TransactionListCubit>();
    final categories = state.filterableCategories;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        children: [
          for (final (label, type) in const [
            ('All', null),
            ('Income', TransactionType.income),
            ('Expenses', TransactionType.expense),
          ])
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(label),
                selected: state.type == type,
                onSelected: (_) => cubit.filterByType(type),
              ),
            ),
          DropdownButton<int?>(
            key: const Key('categoryFilter'),
            value: categories.any((c) => c.id == state.categoryId)
                ? state.categoryId
                : null,
            hint: const Text('Any category'),
            underline: const SizedBox.shrink(),
            items: [
              const DropdownMenuItem(child: Text('Any category')),
              for (final category in categories)
                DropdownMenuItem(
                  value: category.id,
                  child: Text(category.name),
                ),
            ],
            onChanged: cubit.filterByCategory,
          ),
        ],
      ),
    );
  }
}
