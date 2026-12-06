import '../../../../core/domain/app_exception.dart';
import '../../../../core/domain/money.dart';
import '../../../../core/domain/transaction_type.dart';
import '../../../../core/domain/year_month.dart';
import '../../../categories/domain/entities/category_entity.dart';
import '../../../categories/domain/repositories/category_repository.dart';
import '../entities/budget_entity.dart';
import '../repositories/budget_repository.dart';

abstract final class BudgetFields {
  static const category = 'category';
  static const monthlyLimit = 'monthlyLimit';
}

/// Creates or changes the budget of one category for one month.
class SetBudget {
  SetBudget(this._budgets, this._categories);

  final BudgetRepository _budgets;
  final CategoryReader _categories;

  /// Whether [category] can have a budget: active expense categories only.
  /// The single source of this rule; screens use it to offer choices.
  static bool accepts(CategoryEntity category) =>
      category.type == TransactionType.expense && !category.isArchived;

  /// Throws a [ValidationException] when the limit is not positive or the
  /// category is not an active expense category.
  Future<void> call({
    required int categoryId,
    required YearMonth month,
    required Money monthlyLimit,
  }) async {
    final issues = [
      if (!monthlyLimit.isPositive)
        const ValidationIssue(
          field: BudgetFields.monthlyLimit,
          message: 'Limit must be greater than zero.',
        ),
      ?await _categoryIssue(categoryId),
    ];
    if (issues.isNotEmpty) throw ValidationException(issues);
    await _budgets.upsert(
      BudgetEntity(
        categoryId: categoryId,
        month: month,
        monthlyLimit: monthlyLimit,
      ),
    );
  }

  Future<ValidationIssue?> _categoryIssue(int categoryId) async {
    final category = await _categories.getById(categoryId);
    if (category == null || category.isArchived) {
      return const ValidationIssue(
        field: BudgetFields.category,
        message: 'Choose a category.',
      );
    }
    if (!accepts(category)) {
      return const ValidationIssue(
        field: BudgetFields.category,
        message: 'Budgets can only be set for expense categories.',
      );
    }
    return null;
  }
}
