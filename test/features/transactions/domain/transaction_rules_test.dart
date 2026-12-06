import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:personal_finance_management/core/domain/app_exception.dart';
import 'package:personal_finance_management/core/domain/clock.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/features/categories/domain/repositories/category_repository.dart';
import 'package:personal_finance_management/features/transactions/domain/rules/category_matches_type_rule.dart';
import 'package:personal_finance_management/features/transactions/domain/rules/not_in_future_rule.dart';
import 'package:personal_finance_management/features/transactions/domain/rules/positive_amount_rule.dart';

import '../../../helpers/test_data.dart';

class _MockClock extends Mock implements Clock {}

class _MockCategoryRepository extends Mock implements CategoryRepository {}

void main() {
  final throwsValidation = throwsA(isA<ValidationException>());

  group('PositiveAmountRule', () {
    const rule = PositiveAmountRule();

    test('accepts a positive amount', () async {
      await rule.enforce(aTransaction(amountMinor: 1));
    });

    test('rejects zero', () {
      expect(rule.enforce(aTransaction(amountMinor: 0)), throwsValidation);
    });
  });

  group('NotInFutureRule', () {
    final clock = _MockClock();
    final rule = NotInFutureRule(clock);
    setUp(() => when(clock.now).thenReturn(DateTime(2026, 3, 15, 9)));

    test('accepts any time today, even later than now', () async {
      await rule.enforce(aTransaction(date: DateTime(2026, 3, 15, 23, 59)));
    });

    test('rejects tomorrow', () {
      expect(
        rule.enforce(aTransaction(date: DateTime(2026, 3, 16))),
        throwsValidation,
      );
    });
  });

  group('CategoryMatchesTypeRule', () {
    final categories = _MockCategoryRepository();
    final rule = CategoryMatchesTypeRule(categories);

    test('accepts a category of the same type', () async {
      when(() => categories.getById(1))
          .thenAnswer((_) async => aCategory(id: 1));

      await rule.enforce(aTransaction(categoryId: 1));
    });

    test('rejects an unknown category', () {
      when(() => categories.getById(1)).thenAnswer((_) async => null);

      expect(rule.enforce(aTransaction(categoryId: 1)), throwsValidation);
    });

    test('rejects an income category on an expense', () {
      when(() => categories.getById(1)).thenAnswer(
        (_) async =>
            aCategory(id: 1, name: 'Salary', type: TransactionType.income),
      );

      expect(
        rule.enforce(aTransaction(categoryId: 1)),
        throwsA(
          isA<ValidationException>().having(
            (e) => e.message,
            'message',
            contains('Salary'),
          ),
        ),
      );
    });
  });
}
