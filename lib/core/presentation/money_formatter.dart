import 'package:intl/intl.dart';

import '../domain/money.dart';

/// Formats [Money] for display using the device locale's currency.
class MoneyFormatter {
  MoneyFormatter([String? locale])
    : _full = NumberFormat.simpleCurrency(locale: locale),
      _compact = NumberFormat.compactSimpleCurrency(locale: locale);

  final NumberFormat _full;
  final NumberFormat _compact;

  /// `$1,234.50`
  String format(Money money) => _full.format(money.major);

  /// `+$12.00` or `-$12.00`, for amounts that represent a change.
  String formatSigned(Money money) =>
      money.isNegative ? format(money) : '+${format(money)}';

  /// `$1.2K`, for chart axes.
  String formatCompact(Money money) => _compact.format(money.major);
}
