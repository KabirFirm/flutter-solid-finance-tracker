import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/date_range.dart';
import '../../../../core/domain/transaction_type.dart';
import '../../../../core/domain/year_month.dart';
import 'transaction_entity.dart';

part 'transaction_filter.freezed.dart';

/// Which transactions to fetch: a date range, optionally narrowed to one
/// type, one category and/or a search text.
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

    /// Case-insensitive text looked for in the title and description.
    /// Null means no search. Use [normalizeSearch] to build it from input.
    String? search,
  }) = _TransactionFilter;

  factory TransactionFilter.month(
    YearMonth month, {
    TransactionType? type,
    int? categoryId,
    String? search,
  }) => TransactionFilter(
    range: month.range,
    type: type,
    categoryId: categoryId,
    search: normalizeSearch(search),
  );

  /// Trimmed text, or null when nothing is left to search for.
  static String? normalizeSearch(String? text) {
    final trimmed = text?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }

  /// The meaning of the filter. Repositories may query differently but must
  /// return exactly the transactions this accepts.
  bool matches(TransactionEntity transaction) =>
      range.contains(transaction.transactionDate) &&
      (type == null || transaction.type == type) &&
      (categoryId == null || transaction.categoryId == categoryId) &&
      (search == null || _containsSearch(transaction));

  bool _containsSearch(TransactionEntity transaction) {
    final needle = search!.toLowerCase();
    return transaction.title.toLowerCase().contains(needle) ||
        (transaction.description?.toLowerCase().contains(needle) ?? false);
  }
}
