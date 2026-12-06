import 'package:isar_community/isar.dart';

import '../../../../core/data/storage_guard.dart';
import '../../../categories/domain/repositories/category_usage_checker.dart';
import '../models/budget_model.dart';

/// Tells the categories feature whether a category has a budget in any
/// month.
class IsarBudgetCategoryUsage implements CategoryUsageChecker {
  IsarBudgetCategoryUsage(this._isar);

  final Isar _isar;

  @override
  Future<bool> isCategoryInUse(int categoryId) => guardStorage(
    () => _isar.budgetModels
        .where()
        .categoryIdEqualToAnyMonthKey(categoryId)
        .isNotEmpty(),
  );
}
