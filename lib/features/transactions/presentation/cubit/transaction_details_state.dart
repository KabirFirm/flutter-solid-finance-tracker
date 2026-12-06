import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/categorized_transaction.dart';
import '../../domain/entities/transaction_entity.dart';

part 'transaction_details_state.freezed.dart';

@freezed
sealed class TransactionDetailsState with _$TransactionDetailsState {
  const factory TransactionDetailsState.loading() = TransactionDetailsLoading;

  const factory TransactionDetailsState.loaded(CategorizedTransaction item) =
      TransactionDetailsLoaded;

  /// The transaction no longer exists, for example deleted elsewhere.
  const factory TransactionDetailsState.notFound() = TransactionDetailsNotFound;

  const factory TransactionDetailsState.failure(String message) =
      TransactionDetailsFailure;

  /// Deleted from this screen; the page closes and offers Undo.
  const factory TransactionDetailsState.deleted(TransactionEntity transaction) =
      TransactionDetailsDeleted;
}
