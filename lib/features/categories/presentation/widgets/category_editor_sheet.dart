import 'package:flutter/material.dart';

import '../../../../core/domain/transaction_type.dart';
import '../../../../core/presentation/category_style.dart';
import '../../domain/entities/category_entity.dart';

/// Bottom sheet for creating or editing a category.
///
/// Calls [onSave] and closes only when it returns no error.
class CategoryEditorSheet extends StatefulWidget {
  const CategoryEditorSheet({super.key, this.initial, required this.onSave});

  final CategoryEntity? initial;
  final Future<String?> Function(CategoryEntity category) onSave;

  static Future<void> show(
    BuildContext context, {
    CategoryEntity? initial,
    required Future<String?> Function(CategoryEntity category) onSave,
  }) => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => CategoryEditorSheet(initial: initial, onSave: onSave),
  );

  @override
  State<CategoryEditorSheet> createState() => _CategoryEditorSheetState();
}

class _CategoryEditorSheetState extends State<CategoryEditorSheet> {
  late final _name = TextEditingController(text: widget.initial?.name);
  late TransactionType _type = widget.initial?.type ?? TransactionType.expense;
  late String _iconKey = widget.initial?.iconKey ?? 'other';
  late int _colorValue =
      widget.initial?.colorValue ?? CategoryStyle.colors.first;
  String? _error;
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final base =
        widget.initial ??
        CategoryEntity(name: '', type: _type, iconKey: _iconKey, colorValue: 0);
    final error = await widget.onSave(
      base.copyWith(
        name: _name.text,
        type: _type,
        iconKey: _iconKey,
        colorValue: _colorValue,
      ),
    );
    if (!mounted) return;
    if (error == null) {
      Navigator.of(context).pop();
    } else {
      setState(() {
        _error = error;
        _saving = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.initial != null;
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        0,
        16,
        16 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isEditing ? 'Edit category' : 'New category',
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _name,
              autofocus: !isEditing,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: 'Name',
                border: const OutlineInputBorder(),
                errorText: _error,
              ),
            ),
            const SizedBox(height: 16),
            // Changing the type would mismatch existing transactions.
            SegmentedButton<TransactionType>(
              segments: const [
                ButtonSegment(
                  value: TransactionType.expense,
                  label: Text('Expense'),
                ),
                ButtonSegment(
                  value: TransactionType.income,
                  label: Text('Income'),
                ),
              ],
              selected: {_type},
              onSelectionChanged: isEditing
                  ? null
                  : (selection) => setState(() => _type = selection.single),
            ),
            const SizedBox(height: 16),
            Text('Icon', style: theme.textTheme.labelLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 4,
              runSpacing: 4,
              children: [
                for (final MapEntry(key: key, value: icon)
                    in CategoryStyle.icons.entries)
                  IconButton(
                    isSelected: key == _iconKey,
                    style: IconButton.styleFrom(
                      backgroundColor: key == _iconKey
                          ? Color(_colorValue).withValues(alpha: 0.2)
                          : null,
                    ),
                    icon: Icon(icon, color: Color(_colorValue)),
                    onPressed: () => setState(() => _iconKey = key),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text('Colour', style: theme.textTheme.labelLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final color in CategoryStyle.colors)
                  InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => setState(() => _colorValue = color),
                    child: CircleAvatar(
                      radius: 16,
                      backgroundColor: Color(color),
                      child: color == _colorValue
                          ? const Icon(Icons.check, color: Colors.white)
                          : null,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
