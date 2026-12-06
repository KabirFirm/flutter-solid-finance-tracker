import 'package:freezed_annotation/freezed_annotation.dart';

import 'date_range.dart';

part 'year_month.freezed.dart';

/// A calendar month, used to select which period the app is showing.
@freezed
abstract class YearMonth with _$YearMonth implements Comparable<YearMonth> {
  const YearMonth._();

  @Assert('month >= 1 && month <= 12', 'month must be between 1 and 12')
  const factory YearMonth({required int year, required int month}) = _YearMonth;

  factory YearMonth.fromDate(DateTime date) =>
      YearMonth(year: date.year, month: date.month);

  /// The first moment of the month, in local time.
  DateTime get start => DateTime(year, month);

  /// The first moment of the following month (exclusive end).
  DateTime get end => DateTime(year, month + 1);

  DateRange get range => DateRange(start: start, end: end);

  /// Moves by [months], which may be negative.
  YearMonth addMonths(int months) =>
      YearMonth.fromDate(DateTime(year, month + months));

  YearMonth next() => addMonths(1);
  YearMonth previous() => addMonths(-1);

  bool contains(DateTime date) => date.year == year && date.month == month;

  @override
  int compareTo(YearMonth other) =>
      (year * 12 + month).compareTo(other.year * 12 + other.month);
}
