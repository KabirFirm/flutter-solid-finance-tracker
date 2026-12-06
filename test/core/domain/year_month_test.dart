import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/year_month.dart';

void main() {
  const december = YearMonth(year: 2026, month: 12);

  test('range starts on the first and ends on the first of next month', () {
    expect(december.range.start, DateTime(2026, 12));
    expect(december.range.end, DateTime(2027));
  });

  test('moving across a year boundary', () {
    expect(december.next(), const YearMonth(year: 2027, month: 1));
    expect(const YearMonth(year: 2027, month: 1).previous(), december);
    expect(december.addMonths(-12), const YearMonth(year: 2025, month: 12));
  });

  test('contains and compareTo', () {
    expect(december.contains(DateTime(2026, 12, 31, 23, 59)), isTrue);
    expect(december.contains(DateTime(2027)), isFalse);
    expect(december.compareTo(december.next()), isNegative);
  });

  test('rejects an invalid month', () {
    expect(
      () => YearMonth(year: 2026, month: 13),
      throwsA(isA<AssertionError>()),
    );
  });
}
