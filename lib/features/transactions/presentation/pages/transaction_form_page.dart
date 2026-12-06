import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/domain/transaction_type.dart';
import '../../../../core/presentation/widgets/category_avatar.dart';
import '../../../../core/presentation/widgets/empty_state.dart';
import '../../domain/validation/transaction_fields.dart';
import '../../domain/validation/transaction_rules.dart';
import '../cubit/transaction_form_cubit.dart';
import '../cubit/transaction_form_state.dart';

class TransactionFormPage extends StatelessWidget {
  const TransactionFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TransactionFormCubit, TransactionFormState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == TransactionFormStatus.saved) context.pop();
      },
      builder: (context, state) => Scaffold(
        appBar: AppBar(
          title: Text(state.isEditing ? 'Edit transaction' : 'New transaction'),
        ),
        body: switch (state.status) {
          TransactionFormStatus.loading => const Center(
            child: CircularProgressIndicator(),
          ),
          TransactionFormStatus.notFound => const EmptyState(
            icon: Icons.search_off,
            title: 'Transaction not found',
            message: 'It may have been deleted.',
          ),
          _ => _Form(state: state),
        },
      ),
    );
  }
}

class _Form extends StatelessWidget {
  const _Form({required this.state});

  final TransactionFormState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TransactionFormCubit>();
    final theme = Theme.of(context);
    final categories = state.categoriesForType;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SegmentedButton<TransactionType>(
          segments: const [
            ButtonSegment(
              value: TransactionType.expense,
              label: Text('Expense'),
              icon: Icon(Icons.arrow_upward),
            ),
            ButtonSegment(
              value: TransactionType.income,
              label: Text('Income'),
              icon: Icon(Icons.arrow_downward),
            ),
          ],
          selected: {state.type},
          onSelectionChanged: (selection) =>
              cubit.typeChanged(selection.single),
        ),
        const SizedBox(height: 16),
        TextFormField(
          key: const Key('titleField'),
          initialValue: state.title,
          autofocus: !state.isEditing,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(
            labelText: 'Title',
            border: const OutlineInputBorder(),
            errorText: state.errorFor(TransactionFields.title),
          ),
          onChanged: cubit.titleChanged,
        ),
        const SizedBox(height: 16),
        TextFormField(
          key: const Key('amountField'),
          initialValue: state.amountText,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            labelText: 'Amount',
            border: const OutlineInputBorder(),
            errorText: state.errorFor(TransactionFields.amount),
          ),
          onChanged: cubit.amountChanged,
        ),
        const SizedBox(height: 16),
        Text('Category', style: theme.textTheme.labelLarge),
        const SizedBox(height: 8),
        if (categories.isEmpty)
          const Text('No categories yet. Add one on the Categories tab.')
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final category in categories)
                ChoiceChip(
                  avatar: CategoryAvatar(
                    iconKey: category.iconKey,
                    colorValue: category.colorValue,
                    radius: 10,
                  ),
                  label: Text(category.name),
                  selected: category.id == state.categoryId,
                  onSelected: (_) => cubit.categoryChanged(category.id!),
                ),
            ],
          ),
        if (state.errorFor(TransactionFields.category) case final message?)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              message,
              style: TextStyle(color: theme.colorScheme.error),
            ),
          ),
        const SizedBox(height: 16),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.event_outlined),
          title: Text(DateFormat.yMMMMEEEEd().format(state.transactionDate)),
          subtitle: switch (state.errorFor(TransactionFields.transactionDate)) {
            final message? => Text(
              message,
              style: TextStyle(color: theme.colorScheme.error),
            ),
            null => null,
          },
          trailing: const Icon(Icons.edit_calendar_outlined),
          onTap: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: state.transactionDate,
              firstDate: DateTime(2000),
              lastDate: state.latestAllowedDate,
            );
            if (picked != null) cubit.dateChanged(picked);
          },
        ),
        const SizedBox(height: 8),
        TextFormField(
          initialValue: state.description,
          maxLength: DescriptionLengthRule.maxLength,
          maxLines: null,
          decoration: InputDecoration(
            labelText: 'Description (optional)',
            border: const OutlineInputBorder(),
            errorText: state.errorFor(TransactionFields.description),
          ),
          onChanged: cubit.descriptionChanged,
        ),
        if (state.errorMessage case final message?)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              message,
              style: TextStyle(color: theme.colorScheme.error),
            ),
          ),
        const SizedBox(height: 8),
        FilledButton(
          onPressed: state.status == TransactionFormStatus.saving
              ? null
              : cubit.submit,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
