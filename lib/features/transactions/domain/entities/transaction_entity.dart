import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/money.dart';
import '../../../../core/domain/transaction_type.dart';

part 'transaction_entity.freezed.dart';

/// One income or expense entry.
///
/// [amount] is always stored as a positive value; [type] says which way the
/// money moved. Use [signedAmount] when adding transactions together.
@freezed
abstract class TransactionEntity with _$TransactionEntity {
  const TransactionEntity._();

  const factory TransactionEntity({
    int? id,
    required Money amount,
    required TransactionType type,
    required int categoryId,
    required DateTime date,
    String? note,
  }) = _TransactionEntity;

  bool get isNew => id == null;

  /// Positive for income, negative for expenses.
  Money get signedAmount => switch (type) {
    TransactionType.income => amount,
    TransactionType.expense => -amount,
  };
}
