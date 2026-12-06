import 'package:flutter/material.dart';

import '../../../../core/domain/money.dart';
import '../../../categories/domain/entities/category_entity.dart';

/// Dialog for setting a budget limit.
///
/// Pass [category] to edit that category's budget, or [choices] to let the
/// user pick a category for a new one.
class BudgetEditorDialog extends StatefulWidget {
  const BudgetEditorDialog({
    super.key,
    this.category,
    this.choices = const [],
    this.initialLimit,
    required this.onSave,
    this.onRemove,
  });

  final CategoryEntity? category;
  final List<CategoryEntity> choices;
  final Money? initialLimit;
  final Future<String?> Function(int categoryId, Money limit) onSave;
  final Future<String?> Function()? onRemove;

  @override
  State<BudgetEditorDialog> createState() => _BudgetEditorDialogState();
}

class _BudgetEditorDialogState extends State<BudgetEditorDialog> {
  late final _amount = TextEditingController(
    text: widget.initialLimit?.toInputString(),
  );
  late int? _categoryId = widget.category?.id;
  String? _error;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  Future<void> _run(Future<String?> Function() action) async {
    final error = await action();
    if (!mounted) return;
    if (error == null) {
      Navigator.of(context).pop();
    } else {
      setState(() => _error = error);
    }
  }

  void _save() {
    final categoryId = _categoryId;
    final limit = Money.tryParse(_amount.text);
    if (categoryId == null) {
      setState(() => _error = 'Choose a category.');
    } else if (limit == null) {
      setState(() => _error = 'Enter an amount such as 250');
    } else {
      _run(() => widget.onSave(categoryId, limit));
    }
  }

  @override
  Widget build(BuildContext context) {
    final category = widget.category;
    return AlertDialog(
      title: Text(category == null ? 'New budget' : category.name),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (category == null)
            DropdownButtonFormField<int>(
              initialValue: _categoryId,
              decoration: const InputDecoration(labelText: 'Category'),
              items: [
                for (final choice in widget.choices)
                  DropdownMenuItem(value: choice.id, child: Text(choice.name)),
              ],
              onChanged: (id) => setState(() => _categoryId = id),
            ),
          TextField(
            controller: _amount,
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: 'Monthly limit',
              errorText: _error,
            ),
          ),
        ],
      ),
      actions: [
        if (widget.onRemove case final onRemove?)
          TextButton(
            onPressed: () => _run(onRemove),
            child: const Text('Remove'),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _save, child: const Text('Save')),
      ],
    );
  }
}
