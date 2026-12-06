import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/money.dart';
import '../../../../core/domain/transaction_type.dart';

part 'transaction_input.freezed.dart';

/// What a user submits to create ([id] null) or change a transaction.
///
/// The timestamps are left out on purpose: `SaveTransaction` sets them, so
/// callers cannot forge them.
@freezed
abstract class TransactionInput with _$TransactionInput {
  const factory TransactionInput({
    int? id,
    required String title,
    required Money amount,
    required TransactionType type,
    required int categoryId,
    String? description,
    required DateTime transactionDate,
  }) = _TransactionInput;
}
