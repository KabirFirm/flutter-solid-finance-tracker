import '../../../../core/domain/app_exception.dart';
import '../../../categories/domain/repositories/category_repository.dart';
import '../entities/transaction_entity.dart';
import 'transaction_rule.dart';

/// The category must exist and be of the same type as the transaction, so an
/// expense can never be filed under "Salary".
class CategoryMatchesTypeRule implements TransactionRule {
  const CategoryMatchesTypeRule(this._categories);

  final CategoryRepository _categories;

  @override
  Future<void> enforce(TransactionEntity transaction) async {
    final category = await _categories.getById(transaction.categoryId);
    if (category == null) {
      throw const ValidationException('Choose a category.');
    }
    if (category.type != transaction.type) {
      throw ValidationException(
        '"${category.name}" cannot be used for this kind of transaction.',
      );
    }
  }
}
