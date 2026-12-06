import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/money.dart';

part 'transaction_totals.freezed.dart';

/// Income and expense added up over some set of transactions.
@freezed
abstract class TransactionTotals with _$TransactionTotals {
  const TransactionTotals._();

  const factory TransactionTotals({
    @Default(Money.zero) Money income,
    @Default(Money.zero) Money expense,
  }) = _TransactionTotals;

  static const empty = TransactionTotals();

  Money get balance => income - expense;

  bool get isEmpty => income.isZero && expense.isZero;
}
