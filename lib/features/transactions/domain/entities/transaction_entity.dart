import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/money.dart';
import '../../../../core/domain/transaction_type.dart';

part 'transaction_entity.freezed.dart';

/// One income or expense entry, as stored.
///
/// [amount] is always positive; [type] says which way the money moved.
/// Use [signedAmount] when adding transactions together. Entries are created
/// through `SaveTransaction`, which stamps [createdAt] and [updatedAt].
@freezed
abstract class TransactionEntity with _$TransactionEntity {
  const TransactionEntity._();

  const factory TransactionEntity({
    int? id,
    required String title,
    required Money amount,
    required TransactionType type,
    required int categoryId,
    String? description,

    /// When the money moved. Chosen by the user.
    required DateTime transactionDate,

    /// When the entry was first saved.
    required DateTime createdAt,

    /// When the entry was last saved.
    required DateTime updatedAt,
  }) = _TransactionEntity;

  bool get isNew => id == null;

  /// Positive for income, negative for expenses.
  Money get signedAmount => switch (type) {
    TransactionType.income => amount,
    TransactionType.expense => -amount,
  };
}
