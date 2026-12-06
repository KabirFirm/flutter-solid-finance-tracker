import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/app_exception.dart';
import 'package:personal_finance_management/features/transactions/domain/validation/transaction_rules.dart';
import 'package:personal_finance_management/features/transactions/domain/validation/transaction_validator.dart';

import '../../../helpers/test_data.dart';

void main() {
  const validator = TransactionValidator([
    TitleRule(),
    PositiveAmountRule(),
    DescriptionLengthRule(),
  ]);

  test('passes a valid transaction', () async {
    await validator.validate(aTransaction());
  });

  test('reports every broken rule at once, in rule order', () async {
    await expectLater(
      validator.validate(aTransaction(title: '', amountMinor: 0)),
      throwsA(
        isA<ValidationException>().having(
          (e) => e.issues.map((issue) => issue.field),
          'fields',
          ['title', 'amount'],
        ),
      ),
    );
  });

  test('with no rules, everything passes', () async {
    await const TransactionValidator([]).validate(aTransaction(title: ''));
  });
}
