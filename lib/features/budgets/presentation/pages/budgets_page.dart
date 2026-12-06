import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/domain/year_month.dart';
import '../../../../core/presentation/selected_month_cubit.dart';
import '../../../../core/presentation/show_message.dart';
import '../../../../core/presentation/widgets/empty_state.dart';
import '../../../../core/presentation/widgets/failure_view.dart';
import '../../../../core/presentation/widgets/month_switcher.dart';
import '../../../categories/domain/entities/category_entity.dart';
import '../../domain/entities/budget_progress.dart';
import '../cubit/budgets_cubit.dart';
import '../cubit/budgets_state.dart';
import '../widgets/budget_card.dart';
import '../widgets/budget_editor_dialog.dart';

class BudgetsPage extends StatelessWidget {
  const BudgetsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SelectedMonthCubit, YearMonth>(
      listener: (context, month) =>
          context.read<BudgetsCubit>().watchMonth(month),
      child: BlocBuilder<BudgetsCubit, BudgetsState>(
        builder: (context, state) => Scaffold(
          appBar: AppBar(
            title: const Text('Budgets'),
            bottom: const MonthSwitcher(),
          ),
          floatingActionButton: switch (state) {
            BudgetsLoaded(:final unbudgetedCategories) ||
            BudgetsEmpty(:final unbudgetedCategories)
                when unbudgetedCategories.isNotEmpty =>
              FloatingActionButton.extended(
                heroTag: null,
                onPressed: () => _addBudget(context, unbudgetedCategories),
                icon: const Icon(Icons.add),
                label: const Text('Add'),
              ),
            _ => null,
          },
          body: switch (state) {
            BudgetsLoading() => const Center(
              child: CircularProgressIndicator(),
            ),
            BudgetsFailure(:final message) => FailureView(message),
            BudgetsEmpty() => Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const EmptyState(
                  icon: Icons.savings_outlined,
                  title: 'No budgets this month',
                  message:
                      'Set a limit for a category, or start from '
                      "last month's budgets.",
                ),
                OutlinedButton.icon(
                  onPressed: () => _copyPreviousMonth(context),
                  icon: const Icon(Icons.content_copy),
                  label: const Text("Copy last month's budgets"),
                ),
              ],
            ),
            BudgetsLoaded(:final progress) => ListView(
              padding: const EdgeInsets.only(top: 8, bottom: 96),
              children: [
                for (final item in progress)
                  BudgetCard(
                    progress: item,
                    onTap: () => _editBudget(context, item),
                  ),
              ],
            ),
          },
        ),
      ),
    );
  }

  Future<void> _copyPreviousMonth(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final message = await context.read<BudgetsCubit>().copyFromPreviousMonth();
    messenger.showMessage(message);
  }

  void _addBudget(BuildContext context, List<CategoryEntity> choices) {
    final cubit = context.read<BudgetsCubit>();
    showDialog<void>(
      context: context,
      builder: (_) =>
          BudgetEditorDialog(choices: choices, onSave: cubit.setLimit),
    );
  }

  void _editBudget(BuildContext context, BudgetProgress progress) {
    final cubit = context.read<BudgetsCubit>();
    showDialog<void>(
      context: context,
      builder: (_) => BudgetEditorDialog(
        category: progress.category,
        initialLimit: progress.limit,
        onSave: cubit.setLimit,
        onRemove: () => cubit.remove(progress.category.id!),
      ),
    );
  }
}
