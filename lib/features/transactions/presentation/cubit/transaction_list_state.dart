import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../categories/domain/entities/category_entity.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/entities/transaction_totals.dart';

part 'transaction_list_state.freezed.dart';

@freezed
sealed class TransactionListState with _$TransactionListState {
  const factory TransactionListState.loading() = TransactionListLoading;

  const factory TransactionListState.loaded({
    required List<TransactionDay> days,
    required TransactionTotals totals,
  }) = TransactionListLoaded;

  const factory TransactionListState.failure(String message) =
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
