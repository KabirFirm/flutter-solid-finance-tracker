import 'package:personal_finance_management/features/categories/domain/repositories/category_usage_checker.dart';

/// The in-memory counterpart of the Isar usage checkers: answers from a
/// fake repository's current contents.
class InMemoryCategoryUsage implements CategoryUsageChecker {
  InMemoryCategoryUsage(this._isUsed);

  final bool Function(int categoryId) _isUsed;

  @override
  Future<bool> isCategoryInUse(int categoryId) async => _isUsed(categoryId);
}
