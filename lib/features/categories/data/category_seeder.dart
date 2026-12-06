import '../../../core/domain/transaction_type.dart';
import '../domain/entities/category.dart';
import '../domain/repositories/category_repository.dart';

/// Creates the starter categories the first time the app runs.
class CategorySeeder {
  const CategorySeeder(this._categories);

  final CategoryRepository _categories;

  static const defaults = [
    Category(
      name: 'Groceries',
      type: TransactionType.expense,
      iconKey: 'cart',
      colorValue: 0xFF2E7D32,
      isDefault: true,
    ),
    Category(
      name: 'Dining',
      type: TransactionType.expense,
      iconKey: 'restaurant',
      colorValue: 0xFFEF6C00,
      isDefault: true,
    ),
    Category(
      name: 'Transport',
      type: TransactionType.expense,
      iconKey: 'car',
      colorValue: 0xFF1565C0,
      isDefault: true,
    ),
    Category(
      name: 'Housing',
      type: TransactionType.expense,
      iconKey: 'home',
      colorValue: 0xFF6A1B9A,
      isDefault: true,
    ),
    Category(
      name: 'Bills',
      type: TransactionType.expense,
      iconKey: 'receipt',
      colorValue: 0xFF00838F,
      isDefault: true,
    ),
    Category(
      name: 'Health',
      type: TransactionType.expense,
      iconKey: 'health',
      colorValue: 0xFFC62828,
      isDefault: true,
    ),
    Category(
      name: 'Entertainment',
      type: TransactionType.expense,
      iconKey: 'movie',
      colorValue: 0xFFAD1457,
      isDefault: true,
    ),
    Category(
      name: 'Shopping',
      type: TransactionType.expense,
      iconKey: 'bag',
      colorValue: 0xFF4E342E,
      isDefault: true,
    ),
    Category(
      name: 'Salary',
      type: TransactionType.income,
      iconKey: 'work',
      colorValue: 0xFF2E7D32,
      isDefault: true,
    ),
    Category(
      name: 'Freelance',
      type: TransactionType.income,
      iconKey: 'laptop',
      colorValue: 0xFF1565C0,
      isDefault: true,
    ),
    Category(
      name: 'Gifts',
      type: TransactionType.income,
      iconKey: 'gift',
      colorValue: 0xFFAD1457,
      isDefault: true,
    ),
  ];

  /// Saves [defaults] when there are no categories at all, archived included.
  Future<void> seedIfEmpty() async {
    final existing = await _categories.watchAll(includeArchived: true).first;
    if (existing.isNotEmpty) return;
    for (final category in defaults) {
      await _categories.save(category);
    }
  }
}
