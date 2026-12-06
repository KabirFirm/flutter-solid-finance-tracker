import '../../../../core/domain/money.dart';
import '../../../../core/domain/transaction_type.dart';
import '../../../categories/domain/entities/category_entity.dart';
import '../entities/category_expense.dart';
import '../entities/transaction_entity.dart';

/// Breaks expenses down by category. Pure arithmetic, no I/O.
class CategoryExpenseCalculator {
  const CategoryExpenseCalculator();

  /// Total spent per category id. Income is ignored.
  Map<int, Money> totalsByCategory(Iterable<TransactionEntity> transactions) {
    final result = <int, Money>{};
    for (final transaction in transactions) {
      if (transaction.type != TransactionType.expense) continue;
      result.update(
        transaction.categoryId,
        (total) => total + transaction.amount,
        ifAbsent: () => transaction.amount,
      );
    }
    return result;
  }

  /// Spending per category with its share of all expenses, largest first.
  /// Transactions whose category is missing from [categoriesById] are left
  /// out of the list but still count towards the total.
  List<CategoryExpense> breakdown(
    Iterable<TransactionEntity> transactions,
    Map<int, CategoryEntity> categoriesById,
  ) {
    final totals = totalsByCategory(transactions);
    final allExpenses = totals.values.sum();
    return [
      for (final MapEntry(key: categoryId, value: amount) in totals.entries)
        if (categoriesById[categoryId] case final category?)
          CategoryExpense(
            category: category,
            amount: amount,
            share: amount.ratioOf(allExpenses),
          ),
    ]..sort((a, b) => b.amount.compareTo(a.amount));
  }
}
