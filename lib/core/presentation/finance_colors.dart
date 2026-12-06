import 'package:flutter/material.dart';

import '../domain/transaction_type.dart';

/// Income and expense colours that stay readable in light and dark themes.
extension FinanceColors on ColorScheme {
  Color get income => brightness == Brightness.light
      ? const Color(0xFF1B7F3B)
      : const Color(0xFF7BD88F);

  Color get expense => brightness == Brightness.light
      ? const Color(0xFFB3261E)
      : const Color(0xFFF2A49C);

  Color forType(TransactionType type) => switch (type) {
    TransactionType.income => income,
    TransactionType.expense => expense,
  };
}
