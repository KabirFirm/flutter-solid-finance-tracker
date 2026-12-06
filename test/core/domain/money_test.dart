import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/money.dart';

void main() {
  group('Money.tryParse', () {
    test('reads whole and decimal amounts into minor units', () {
      expect(Money.tryParse('12'), const Money(1200));
      expect(Money.tryParse('12.5'), const Money(1250));
      expect(Money.tryParse('12.05'), const Money(1205));
      expect(Money.tryParse(' 0.99 '), const Money(99));
    });

    test('accepts a comma as the decimal separator', () {
      expect(Money.tryParse('7,25'), const Money(725));
    });

    test('rejects input that is not a plain non-negative amount', () {
      for (final input in ['', 'abc', '-5', '1.234', '1.', '.5', '1e3']) {
        expect(Money.tryParse(input), isNull, reason: input);
      }
    });
  });

  test('arithmetic and comparison work on minor units', () {
    const a = Money(1050);
    const b = Money(250);

    expect(a + b, const Money(1300));
    expect(a - b, const Money(800));
    expect(-b, const Money(-250));
    expect(a > b, isTrue);
    expect(b < a, isTrue);
    expect([a, b].sum(), const Money(1300));
  });

  test('ratioOf returns 0 for a zero total', () {
    expect(const Money(50).ratioOf(const Money(200)), 0.25);
    expect(const Money(50).ratioOf(Money.zero), 0);
  });

  test('toInputString always shows two decimals', () {
    expect(const Money(1205).toInputString(), '12.05');
    expect(const Money(7).toInputString(), '0.07');
  });
}
