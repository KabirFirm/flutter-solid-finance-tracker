import 'package:freezed_annotation/freezed_annotation.dart';

part 'date_range.freezed.dart';

/// A span of time where [start] is inclusive and [end] is exclusive.
@freezed
abstract class DateRange with _$DateRange {
  const DateRange._();

  @Assert('!end.isBefore(start)', 'end must not be before start')
  factory DateRange({required DateTime start, required DateTime end}) =
      _DateRange;

  bool contains(DateTime moment) =>
      !moment.isBefore(start) && moment.isBefore(end);
}
