import 'package:isar_community/isar.dart';

import '../../../../core/data/storage_guard.dart';
import '../../../categories/domain/repositories/category_usage_checker.dart';
import '../models/transaction_model.dart';

/// Tells the categories feature whether any transaction uses a category.
class IsarTransactionCategoryUsage implements CategoryUsageChecker {
  IsarTransactionCategoryUsage(this._isar);

  final Isar _isar;

  @override
  Future<bool> isCategoryInUse(int categoryId) => guardStorage(
    () => _isar.transactionModels
        .where()
        .categoryIdEqualTo(categoryId)
        .isNotEmpty(),
  );
}
