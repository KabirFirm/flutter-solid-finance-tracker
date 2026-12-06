import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../categories/domain/entities/category_entity.dart';
import 'transaction_entity.dart';

part 'categorized_transaction.freezed.dart';

/// A transaction together with the category it is filed under, ready to
/// show. [category] is null only if the category row is missing.
@freezed
abstract class CategorizedTransaction with _$CategorizedTransaction {
  const factory CategorizedTransaction({
    required TransactionEntity transaction,
    required CategoryEntity? category,
  }) = _CategorizedTransaction;
}
