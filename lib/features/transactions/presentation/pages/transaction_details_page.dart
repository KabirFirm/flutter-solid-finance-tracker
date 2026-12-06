import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../app/routes.dart';
import '../../../../core/domain/transaction_type.dart';
import '../../../../core/presentation/finance_colors.dart';
import '../../../../core/presentation/money_formatter.dart';
import '../../../../core/presentation/show_message.dart';
import '../../../../core/presentation/widgets/category_avatar.dart';
import '../../../../core/presentation/widgets/empty_state.dart';
import '../../../../core/presentation/widgets/failure_view.dart';
import '../../domain/entities/categorized_transaction.dart';
import '../cubit/transaction_details_cubit.dart';
import '../cubit/transaction_details_state.dart';

class TransactionDetailsPage extends StatelessWidget {
  const TransactionDetailsPage({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TransactionDetailsCubit, TransactionDetailsState>(
      listenWhen: (_, current) => current is TransactionDetailsDeleted,
      listener: (context, state) =>
          _closeAfterDelete(context, state as TransactionDetailsDeleted),
      builder: (context, state) => Scaffold(
        appBar: AppBar(
          title: const Text('Transaction'),
          actions: [
            if (state is TransactionDetailsLoaded) ...[
              IconButton(
                tooltip: 'Edit',
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => _edit(context),
              ),
              IconButton(
                tooltip: 'Delete',
                icon: const Icon(Icons.delete_outline),
                onPressed: () => _confirmDelete(context),
              ),
            ],
          ],
        ),
        body: switch (state) {
          TransactionDetailsLoading() || TransactionDetailsDeleted() =>
            const Center(child: CircularProgressIndicator()),
          TransactionDetailsNotFound() => const EmptyState(
            icon: Icons.search_off,
            title: 'Transaction not found',
            message: 'It may have been deleted.',
          ),
          TransactionDetailsFailure(:final message) => FailureView(message),
          TransactionDetailsLoaded(:final item) => _Details(item: item),
        },
      ),
    );
  }

  Future<void> _edit(BuildContext context) async {
    final cubit = context.read<TransactionDetailsCubit>();
    await context.push(AppRoutes.editTransaction(id));
    await cubit.load(id);
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final cubit = context.read<TransactionDetailsCubit>();
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete this transaction?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final error = await cubit.delete();
    if (error != null) {
      messenger.showMessage(error);
    }
  }

  void _closeAfterDelete(
    BuildContext context,
    TransactionDetailsDeleted state,
  ) {
    final cubit = context.read<TransactionDetailsCubit>();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text('Transaction deleted'),
          action: SnackBarAction(
            label: 'Undo',
            onPressed: () => cubit.restore(state.transaction),
          ),
        ),
      );
    context.pop();
  }
}

class _Details extends StatelessWidget {
  const _Details({required this.item});

  final CategorizedTransaction item;

  @override
  Widget build(BuildContext context) {
    final transaction = item.transaction;
    final category = item.category;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final formatter = context.read<MoneyFormatter>();
    final dateFormat = DateFormat.yMMMMEEEEd();
    final stampFormat = DateFormat.yMMMd().add_jm();
    final isIncome = transaction.type == TransactionType.income;
    final description = transaction.description;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Center(
          child: Column(
            children: [
              CategoryAvatar(
                iconKey: category?.iconKey ?? 'other',
                colorValue: category?.colorValue ?? colors.outline.toARGB32(),
                radius: 28,
              ),
              const SizedBox(height: 12),
              Text(
                transaction.title,
                style: theme.textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                formatter.formatSigned(transaction.signedAmount),
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: colors.forType(transaction.type),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Chip(
                avatar: Icon(
                  isIncome ? Icons.arrow_downward : Icons.arrow_upward,
                  size: 18,
                  color: colors.forType(transaction.type),
                ),
                label: Text(isIncome ? 'Income' : 'Expense'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Column(
            children: [
              _DetailRow(
                icon: Icons.category_outlined,
                label: 'Category',
                value: category?.name ?? 'Unknown category',
              ),
              _DetailRow(
                icon: Icons.event_outlined,
                label: 'Date',
                value: dateFormat.format(transaction.transactionDate),
              ),
              if (description != null)
                _DetailRow(
                  icon: Icons.notes_outlined,
                  label: 'Description',
                  value: description,
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Added ${stampFormat.format(transaction.createdAt)}'
          '${transaction.updatedAt == transaction.createdAt ? '' : ' · '
                    'edited ${stampFormat.format(transaction.updatedAt)}'}',
          style: theme.textTheme.bodySmall?.copyWith(
            color: colors.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) =>
      ListTile(leading: Icon(icon), title: Text(label), subtitle: Text(value));
}
