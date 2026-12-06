import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/domain/transaction_type.dart';
import '../../../../core/presentation/show_message.dart';
import '../../../../core/presentation/widgets/category_avatar.dart';
import '../../../../core/presentation/widgets/empty_state.dart';
import '../../../../core/presentation/widgets/failure_view.dart';
import '../../domain/entities/category_entity.dart';
import '../cubit/categories_cubit.dart';
import '../cubit/categories_state.dart';
import '../widgets/category_editor_sheet.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CategoriesCubit>();
    return Scaffold(
      appBar: AppBar(title: const Text('Categories')),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: null,
        onPressed: () => CategoryEditorSheet.show(context, onSave: cubit.save),
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
      body: BlocBuilder<CategoriesCubit, CategoriesState>(
        builder: (context, state) => switch (state) {
          CategoriesLoading() => const Center(
            child: CircularProgressIndicator(),
          ),
          CategoriesFailure(:final message) => FailureView(message),
          CategoriesEmpty() => const EmptyState(
            icon: Icons.category_outlined,
            title: 'No categories',
            message: 'Tap Add to create one.',
          ),
          CategoriesLoaded(:final categories) => ListView(
            padding: const EdgeInsets.only(bottom: 96),
            children: [
              for (final type in TransactionType.values) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                  child: Text(
                    type == TransactionType.expense ? 'Expenses' : 'Income',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
                for (final category in categories.where((c) => c.type == type))
                  _CategoryTile(category: category),
              ],
            ],
          ),
        },
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.category});

  final CategoryEntity category;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CategoriesCubit>();
    return ListTile(
      leading: CategoryAvatar(
        iconKey: category.iconKey,
        colorValue: category.colorValue,
      ),
      title: Text(category.name),
      subtitle: category.isDefault ? const Text('Default') : null,
      onTap: () => CategoryEditorSheet.show(
        context,
        initial: category,
        onSave: cubit.save,
      ),
      trailing: IconButton(
        tooltip: 'Delete ${category.name}',
        icon: const Icon(Icons.delete_outline),
        onPressed: () => _confirmDelete(context),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final cubit = context.read<CategoriesCubit>();
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete "${category.name}"?'),
        content: const Text(
          'If transactions or a budget use it, it is archived instead so '
          'your history stays intact.',
        ),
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
    final message = await cubit.delete(category);
    messenger.showMessage(message);
  }
}
