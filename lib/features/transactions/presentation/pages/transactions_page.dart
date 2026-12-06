import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../app/routes.dart';
import '../../../../core/domain/year_month.dart';
import '../../../../core/presentation/finance_colors.dart';
import '../../../../core/presentation/money_formatter.dart';
import '../../../../core/presentation/selected_month_cubit.dart';
import '../../../../core/presentation/widgets/empty_state.dart';
import '../../../../core/presentation/widgets/failure_view.dart';
import '../../../../core/presentation/widgets/month_switcher.dart';
import '../../domain/entities/categorized_transaction.dart';
import '../../domain/entities/transaction_totals.dart';
import '../cubit/transaction_list_cubit.dart';
import '../cubit/transaction_list_state.dart';
import '../widgets/transaction_filter_bar.dart';
import '../widgets/transaction_search_field.dart';
import '../widgets/transaction_tile.dart';

class TransactionsPage extends StatelessWidget {
  const TransactionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SelectedMonthCubit, YearMonth>(
      listener: (context, month) =>
          context.read<TransactionListCubit>().watchMonth(month),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Transactions'),
          bottom: const MonthSwitcher(),
        ),
        floatingActionButton: FloatingActionButton.extended(
          heroTag: null,
          onPressed: () => context.push(AppRoutes.newTransaction),
          icon: const Icon(Icons.add),
          label: const Text('Add'),
        ),
        body: BlocBuilder<TransactionListCubit, TransactionListState>(
          builder: (context, state) => Column(
            children: [
              const TransactionSearchField(),
              TransactionFilterBar(state: state),
              Expanded(
                child: switch (state.view) {
                  TransactionListLoading() => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  TransactionListFailure(:final message) => FailureView(
                    message,
                  ),
                  TransactionListEmpty(filtered: true) => EmptyState(
                    icon: Icons.filter_alt_off_outlined,
                    title: 'Nothing matches',
                    message: 'Try another search, type or category.',
                    action: TextButton(
                      onPressed: context
                          .read<TransactionListCubit>()
                          .clearFilters,
                      child: const Text('Clear filters'),
                    ),
                  ),
                  TransactionListEmpty() => const EmptyState(
                    icon: Icons.receipt_long_outlined,
                    title: 'No transactions this month',
                    message: 'Tap Add to record income or an expense.',
                  ),
                  TransactionListLoaded(:final days, :final totals) => _List(
                    days: days,
                    totals: totals,
                  ),
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _List extends StatelessWidget {
  const _List({required this.days, required this.totals});

  final List<TransactionDay> days;
  final TransactionTotals totals;

  @override
  Widget build(BuildContext context) {
    final dayFormat = DateFormat.MMMEd();
    return ListView(
      padding: const EdgeInsets.only(bottom: 96),
      children: [
        _MonthTotals(totals: totals),
        for (final day in days) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Text(
              dayFormat.format(day.day),
              style: Theme.of(context).textTheme.labelLarge,
            ),
          ),
          for (final item in day.items)
            Dismissible(
              key: ValueKey(item.transaction.id),
              direction: DismissDirection.endToStart,
              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                color: Theme.of(context).colorScheme.errorContainer,
                child: const Icon(Icons.delete_outline),
              ),
              onDismissed: (_) => _delete(context, item),
              child: TransactionTile(
                item: item,
                onTap: () => context.push(
                  AppRoutes.transactionDetails(item.transaction.id!),
                ),
              ),
            ),
        ],
      ],
    );
  }

  Future<void> _delete(
    BuildContext context,
    CategorizedTransaction item,
  ) async {
    final cubit = context.read<TransactionListCubit>();
    final messenger = ScaffoldMessenger.of(context);
    final error = await cubit.delete(item.transaction);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(error ?? 'Transaction deleted'),
          action: error != null
              ? null
              : SnackBarAction(
                  label: 'Undo',
                  onPressed: () => cubit.restore(item.transaction),
                ),
        ),
      );
  }
}

class _MonthTotals extends StatelessWidget {
  const _MonthTotals({required this.totals});

  final TransactionTotals totals;

  @override
  Widget build(BuildContext context) {
    final formatter = context.read<MoneyFormatter>();
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    Widget column(String label, String value, Color color) => Expanded(
      child: Column(
        children: [
          Text(label, style: textTheme.labelMedium),
          const SizedBox(height: 4),
          Text(value, style: textTheme.titleSmall?.copyWith(color: color)),
        ],
      ),
    );
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            column('Income', formatter.format(totals.income), colors.income),
            column(
              'Expenses',
              formatter.format(totals.expense),
              colors.expense,
            ),
            column(
              'Balance',
              formatter.formatSigned(totals.balance),
              colors.onSurface,
            ),
          ],
        ),
      ),
    );
  }
}
