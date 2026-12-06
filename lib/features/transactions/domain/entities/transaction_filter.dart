import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/date_range.dart';
import '../../../../core/domain/transaction_type.dart';
import '../../../../core/domain/year_month.dart';
import 'transaction_entity.dart';

part 'transaction_filter.freezed.dart';

/// Which transactions to fetch: a date range, optionally narrowed to one
/// type and/or one category.
@freezed
abstract class TransactionFilter with _$TransactionFilter {
  const TransactionFilter._();

  const factory TransactionFilter({
    /// Start inclusive, end exclusive, on `transactionDate`.
    required DateRange range,

    /// Null means both income and expenses.
    TransactionType? type,

    /// Null means every category.
    int? categoryId,
  }) = _TransactionFilter;

  factory TransactionFilter.month(
    YearMonth month, {
    TransactionType? type,
    int? categoryId,
  }) =>
      TransactionFilter(range: month.range, type: type, categoryId: categoryId);

  /// The meaning of the filter. Repositories may query differently but must
  /// return exactly the transactions this accepts.
  bool matches(TransactionEntity transaction) =>
      range.contains(transaction.transactionDate) &&
      (type == null || transaction.type == type) &&
      (categoryId == null || transaction.categoryId == categoryId);
}
