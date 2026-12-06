import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/transaction_type.dart';
import '../../../categories/domain/entities/category_entity.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/entities/transaction_totals.dart';

part 'transaction_list_state.freezed.dart';

/// The transactions screen: the active filters, the categories they can be
/// chosen from, and what to show.
@freezed
abstract class TransactionListState with _$TransactionListState {
  const TransactionListState._();

  const factory TransactionListState({
    /// Null shows both income and expenses.
    TransactionType? type,

    /// Null shows every category.
    int? categoryId,

    /// All categories, archived included, for labels and filter choices.
    @Default([]) List<CategoryEntity> categories,
    @Default(TransactionListView.loading()) TransactionListView view,
  }) = _TransactionListState;

  bool get hasActiveFilter => type != null || categoryId != null;

  /// Active categories that make sense for the current type filter.
  List<CategoryEntity> get filterableCategories => categories
      .where((c) => !c.isArchived && (type == null || c.type == type))
      .toList();
}

@freezed
sealed class TransactionListView with _$TransactionListView {
  const factory TransactionListView.loading() = TransactionListLoading;

  /// Nothing matches. [filtered] tells "no transactions this month" apart
  /// from "none match the filters".
  const factory TransactionListView.empty({required bool filtered}) =
      TransactionListEmpty;

  const factory TransactionListView.loaded({
    required List<TransactionDay> days,
    required TransactionTotals totals,
  }) = TransactionListLoaded;

  const factory TransactionListView.failure(String message) =
      TransactionListFailure;
}

/// Transactions that happened on one calendar day, newest first.
@freezed
abstract class TransactionDay with _$TransactionDay {
  const factory TransactionDay({
    required DateTime day,
    required List<TransactionListItem> items,
  }) = _TransactionDay;
}

/// A transaction with the category it is filed under.
@freezed
abstract class TransactionListItem with _$TransactionListItem {
  const factory TransactionListItem({
    required TransactionEntity transaction,
    required CategoryEntity? category,
  }) = _TransactionListItem;
}
