import '../../../../core/domain/app_exception.dart';
import '../../../../core/domain/clock.dart';
import '../../../categories/domain/repositories/category_repository.dart';
import '../entities/transaction_entity.dart';
import '../repositories/transaction_repository.dart';
import 'transaction_fields.dart';
import 'transaction_rule.dart';

/// A title is required and kept short enough for a list row.
class TitleRule implements TransactionRule {
  const TitleRule();

  static const maxLength = 60;

  @override
  Future<ValidationIssue?> check(TransactionEntity transaction) async {
    final title = transaction.title.trim();
    if (title.isEmpty) {
      return const ValidationIssue(
        field: TransactionFields.title,
        message: 'Enter a title.',
      );
    }
    if (title.length > maxLength) {
      return const ValidationIssue(
        field: TransactionFields.title,
        message: 'Use at most $maxLength characters.',
      );
    }
    return null;
  }
}

/// An optional description, limited in length.
class DescriptionLengthRule implements TransactionRule {
  const DescriptionLengthRule();

  static const maxLength = 200;

  @override
  Future<ValidationIssue?> check(TransactionEntity transaction) async {
    final description = transaction.description;
    if (description != null && description.length > maxLength) {
      return const ValidationIssue(
        field: TransactionFields.description,
        message: 'Use at most $maxLength characters.',
      );
    }
    return null;
  }
}

class PositiveAmountRule implements TransactionRule {
  const PositiveAmountRule();

  @override
  Future<ValidationIssue?> check(TransactionEntity transaction) async =>
      transaction.amount.isPositive
      ? null
      : const ValidationIssue(
          field: TransactionFields.amount,
          message: 'Amount must be greater than zero.',
        );
}

/// Transactions record what already happened, so they cannot be dated after
/// today. Any time on today's date is allowed.
class NotInFutureRule implements TransactionRule {
  const NotInFutureRule(this._clock);

  final Clock _clock;

  @override
  Future<ValidationIssue?> check(TransactionEntity transaction) async {
    final now = _clock.now();
    final startOfTomorrow = DateTime(now.year, now.month, now.day + 1);
    return transaction.transactionDate.isBefore(startOfTomorrow)
        ? null
        : const ValidationIssue(
            field: TransactionFields.transactionDate,
            message: 'Date cannot be in the future.',
          );
  }
}

/// The category must exist and be of the same type as the transaction, so an
/// expense can never be filed under "Salary".
class CategoryMatchesTypeRule implements TransactionRule {
  const CategoryMatchesTypeRule(this._categories);

  final CategoryReader _categories;

  @override
  Future<ValidationIssue?> check(TransactionEntity transaction) async {
    final category = await _categories.getById(transaction.categoryId);
    if (category == null) {
      return const ValidationIssue(
        field: TransactionFields.category,
        message: 'Choose a category.',
      );
    }
    if (category.type != transaction.type) {
      return ValidationIssue(
        field: TransactionFields.category,
        message:
            '"${category.name}" cannot be used for this kind of transaction.',
      );
    }
    return null;
  }
}

/// Archived categories take no new entries.
///
/// An existing transaction may keep the archived category it already has,
/// so old records stay editable; it may not be moved into one.
class ActiveCategoryRule implements TransactionRule {
  const ActiveCategoryRule(this._categories, this._transactions);

  final CategoryReader _categories;
  final TransactionReader _transactions;

  @override
  Future<ValidationIssue?> check(TransactionEntity transaction) async {
    final category = await _categories.getById(transaction.categoryId);
    // A missing category is CategoryMatchesTypeRule's concern.
    if (category == null || !category.isArchived) return null;
    final id = transaction.id;
    if (id != null) {
      final stored = await _transactions.getById(id);
      if (stored?.categoryId == transaction.categoryId) return null;
    }
    return ValidationIssue(
      field: TransactionFields.category,
      message: '"${category.name}" is archived. Choose another category.',
    );
  }
}
