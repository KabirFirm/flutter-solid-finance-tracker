import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_filter.dart';

import '../../../helpers/test_data.dart';

void main() {
  test('month covers the whole month and nothing else', () {
    final filter = TransactionFilter.month(march2026);

    expect(
      filter.matches(aTransaction(transactionDate: DateTime(2026, 3))),
      isTrue,
    );
    expect(
      filter.matches(
        aTransaction(transactionDate: DateTime(2026, 3, 31, 23, 59)),
      ),
      isTrue,
    );
    expect(
      filter.matches(aTransaction(transactionDate: DateTime(2026, 4))),
      isFalse,
    );
  });

  test('type and category narrow the match', () {
    final filter = TransactionFilter.month(
      march2026,
      type: TransactionType.expense,
      categoryId: 2,
    );

    expect(filter.matches(aTransaction(categoryId: 2)), isTrue);
    expect(filter.matches(aTransaction(categoryId: 3)), isFalse);
    expect(
      filter.matches(aTransaction(categoryId: 2, type: TransactionType.income)),
      isFalse,
    );
  });
}
