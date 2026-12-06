import 'package:freezed_annotation/freezed_annotation.dart';

part 'money.freezed.dart';

/// An amount of money stored in minor units (for example cents).
///
/// Integers are used so that sums never suffer from floating-point drift.
/// The app works with a single currency that has two decimal places.
@freezed
abstract class Money with _$Money implements Comparable<Money> {
  const Money._();

  const factory Money(int minorUnits) = _Money;

  static const zero = Money(0);
  static const minorUnitsPerMajor = 100;

  static final _inputPattern = RegExp(r'^(\d{1,12})(?:\.(\d{1,2}))?$');

  /// Parses user input such as `12`, `12.5` or `12,50`.
  ///
  /// Returns `null` when the input is not a non-negative amount with at most
  /// two decimal places.
  static Money? tryParse(String input) {
    final normalized = input.trim().replaceAll(',', '.');
    final match = _inputPattern.firstMatch(normalized);
    if (match == null) return null;
    final major = int.parse(match.group(1)!);
    final fraction = int.parse((match.group(2) ?? '').padRight(2, '0'));
    return Money(major * minorUnitsPerMajor + fraction);
  }

  /// The amount in major units, for display and charts only.
  double get major => minorUnits / minorUnitsPerMajor;

  bool get isZero => minorUnits == 0;
  bool get isPositive => minorUnits > 0;
  bool get isNegative => minorUnits < 0;

  Money operator +(Money other) => Money(minorUnits + other.minorUnits);
  Money operator -(Money other) => Money(minorUnits - other.minorUnits);
  Money operator -() => Money(-minorUnits);

  bool operator >(Money other) => minorUnits > other.minorUnits;
  bool operator <(Money other) => minorUnits < other.minorUnits;

  /// This amount as a fraction of [total]; `0` when [total] is zero.
  double ratioOf(Money total) =>
      total.isZero ? 0 : minorUnits / total.minorUnits;

  /// Formats the amount with two decimals, for example in an input field.
  String toInputString() {
    final whole = minorUnits ~/ minorUnitsPerMajor;
    final fraction = (minorUnits.abs() % minorUnitsPerMajor).toString().padLeft(
      2,
      '0',
    );
    return '$whole.$fraction';
  }

  @override
  int compareTo(Money other) => minorUnits.compareTo(other.minorUnits);
}

extension MoneySum on Iterable<Money> {
  Money sum() => fold(Money.zero, (total, money) => total + money);
}
