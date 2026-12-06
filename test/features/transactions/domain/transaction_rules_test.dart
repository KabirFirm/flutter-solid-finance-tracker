import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:personal_finance_management/core/domain/app_exception.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/features/categories/domain/repositories/category_repository.dart';
import 'package:personal_finance_management/features/transactions/domain/validation/transaction_fields.dart';
import 'package:personal_finance_management/features/transactions/domain/validation/transaction_rules.dart';

import '../../../fakes/in_memory_category_repository.dart';
import '../../../fakes/in_memory_transaction_repository.dart';
import '../../../helpers/fixed_clock.dart';
import '../../../helpers/test_data.dart';

class _MockCategoryReader extends Mock implements CategoryReader {}

void main() {
  Matcher issueOn(String field) =>
      isA<ValidationIssue>().having((issue) => issue.field, 'field', field);

  group('TitleRule', () {
    const rule = TitleRule();

    test('accepts a short title', () async {
      expect(await rule.check(aTransaction(title: 'Rent')), isNull);
    });

    test('rejects a blank title', () async {
      expect(
        await rule.check(aTransaction(title: '   ')),
        issueOn(TransactionFields.title),
      );
    });

    test('rejects a title over the maximum length', () async {
      final tooLong = 'x' * (TitleRule.maxLength + 1);

      expect(await rule.check(aTransaction(title: tooLong)), isNotNull);
      expect(
        await rule.check(aTransaction(title: 'x' * TitleRule.maxLength)),
        isNull,
      );
    });
  });

  group('DescriptionLengthRule', () {
    const rule = DescriptionLengthRule();

    test('accepts no description and a short one', () async {
      expect(await rule.check(aTransaction()), isNull);
      expect(await rule.check(aTransaction(description: 'ok')), isNull);
    });

    test('rejects a description over the maximum length', () async {
      final tooLong = 'x' * (DescriptionLengthRule.maxLength + 1);

      expect(
        await rule.check(aTransaction(description: tooLong)),
        issueOn(TransactionFields.description),
      );
    });
  });

  group('PositiveAmountRule', () {
    const rule = PositiveAmountRule();

    test('accepts one minor unit', () async {
      expect(await rule.check(aTransaction(amountMinor: 1)), isNull);
    });

    test('rejects zero', () async {
      expect(
        await rule.check(aTransaction(amountMinor: 0)),
        issueOn(TransactionFields.amount),
      );
    });
  });

  group('NotInFutureRule', () {
    final rule = NotInFutureRule(FixedClock(DateTime(2026, 3, 15, 9)));

    test('accepts any time today, even later than now', () async {
      expect(
        await rule.check(
          aTransaction(transactionDate: DateTime(2026, 3, 15, 23, 59)),
        ),
        isNull,
      );
    });

    test('rejects tomorrow', () async {
      expect(
        await rule.check(aTransaction(transactionDate: DateTime(2026, 3, 16))),
        issueOn(TransactionFields.transactionDate),
      );
    });
  });

  group('CategoryMatchesTypeRule', () {
    final categories = _MockCategoryReader();
    final rule = CategoryMatchesTypeRule(categories);

    test('accepts a category of the same type', () async {
      when(() => categories.getById(1))
          .thenAnswer((_) async => aCategory(id: 1));

      expect(await rule.check(aTransaction(categoryId: 1)), isNull);
    });

    test('rejects an unknown category', () async {
      when(() => categories.getById(1)).thenAnswer((_) async => null);

      expect(
        await rule.check(aTransaction(categoryId: 1)),
        issueOn(TransactionFields.category),
      );
    });

    test('rejects an income category on an expense', () async {
      when(() => categories.getById(1)).thenAnswer(
        (_) async =>
            aCategory(id: 1, name: 'Salary', type: TransactionType.income),
      );

      final issue = await rule.check(aTransaction(categoryId: 1));

      expect(issue!.message, contains('Salary'));
    });
  });

  group('ActiveCategoryRule', () {
    late InMemoryCategoryRepository categories;
    late InMemoryTransactionRepository transactions;
    late ActiveCategoryRule rule;
    late int active;
    late int archived;
    late int otherArchived;

    setUp(() async {
      categories = InMemoryCategoryRepository();
      transactions = InMemoryTransactionRepository();
      rule = ActiveCategoryRule(categories, transactions);
      active = await categories.save(aCategory(name: 'Dining'));
      archived = await categories.save(
        aCategory(name: 'Old', isArchived: true),
      );
      otherArchived = await categories.save(
        aCategory(name: 'Older', isArchived: true),
      );
    });

    test('accepts an active category', () async {
      expect(await rule.check(aTransaction(categoryId: active)), isNull);
    });

    test('rejects an archived category on a new transaction', () async {
      final issue = await rule.check(aTransaction(categoryId: archived));

      expect(issue, issueOn(TransactionFields.category));
      expect(issue!.message, contains('"Old" is archived'));
    });

    test('lets an existing transaction keep its archived category', () async {
      final id = await transactions.save(aTransaction(categoryId: archived));

      expect(
        await rule.check(aTransaction(id: id, categoryId: archived)),
        isNull,
      );
    });

    test('does not let an edit move into an archived category', () async {
      final id = await transactions.save(aTransaction(categoryId: archived));

      expect(
        await rule.check(aTransaction(id: id, categoryId: otherArchived)),
        issueOn(TransactionFields.category),
      );
    });

    test('leaves unknown categories to CategoryMatchesTypeRule', () async {
      expect(await rule.check(aTransaction(categoryId: 999)), isNull);
    });
  });
}
