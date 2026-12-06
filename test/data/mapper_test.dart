import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/core/domain/year_month.dart';
import 'package:personal_finance_management/features/budgets/data/mappers/budget_mapper.dart';
import 'package:personal_finance_management/features/budgets/data/models/budget_model.dart';
import 'package:personal_finance_management/features/categories/data/mappers/category_mapper.dart';
import 'package:personal_finance_management/features/categories/data/models/category_model.dart';
import 'package:personal_finance_management/features/categories/domain/entities/category_entity.dart';
import 'package:personal_finance_management/features/transactions/data/mappers/transaction_mapper.dart';
import 'package:personal_finance_management/features/transactions/data/models/transaction_model.dart';

import '../helpers/test_data.dart';

/// Mapping is checked field by field here, without a database. The
/// contract tests then check the same entities survive a real Isar round
/// trip.
void main() {
  group('transaction mapper', () {
    final entity = aTransaction(
      id: 7,
      title: 'Rent',
      amountMinor: 123456,
      type: TransactionType.income,
      categoryId: 3,
      description: 'March',
      transactionDate: DateTime(2026, 3, 1, 9),
      createdAt: DateTime(2026, 3, 1, 9, 5),
      updatedAt: DateTime(2026, 3, 2, 10),
    );

    test('entity to model copies every field', () {
      final model = entity.toModel();

      expect(model.id, 7);
      expect(model.title, 'Rent');
      expect(model.amountMinor, 123456);
      expect(model.type, TransactionType.income);
      expect(model.categoryId, 3);
      expect(model.description, 'March');
      expect(model.transactionDate, DateTime(2026, 3, 1, 9));
      expect(model.createdAt, DateTime(2026, 3, 1, 9, 5));
      expect(model.updatedAt, DateTime(2026, 3, 2, 10));
    });

    test('model to entity is the exact inverse', () {
      expect(entity.toModel().toEntity(), entity);
    });

    test('a new entity lets Isar assign the id', () {
      expect(aTransaction().toModel().id, Isar.autoIncrement);
    });

    test('a missing description stays null', () {
      final model = TransactionModel()
        ..id = 1
        ..title = 't'
        ..amountMinor = 1
        ..type = TransactionType.expense
        ..categoryId = 1
        ..transactionDate = DateTime(2026)
        ..createdAt = DateTime(2026)
        ..updatedAt = DateTime(2026);

      expect(model.toEntity().description, isNull);
    });
  });

  group('category mapper', () {
    const entity = CategoryEntity(
      id: 4,
      name: 'Salary',
      type: TransactionType.income,
      iconKey: 'work',
      colorValue: 0xFF123456,
      isArchived: true,
      isDefault: true,
    );

    test('round trip keeps every field', () {
      expect(entity.toModel().toEntity(), entity);
    });

    test('entity to model copies every field', () {
      final model = entity.toModel();

      expect(
        [model.id, model.name, model.type, model.iconKey, model.colorValue],
        [4, 'Salary', TransactionType.income, 'work', 0xFF123456],
      );
      expect([model.isArchived, model.isDefault], [true, true]);
    });

    test('a new entity lets Isar assign the id', () {
      expect(aCategory().toModel().id, Isar.autoIncrement);
    });

    test('a stored model maps back with its id', () {
      final model = CategoryModel()
        ..id = 12
        ..name = 'Pets'
        ..type = TransactionType.expense
        ..iconKey = 'pets'
        ..colorValue = 1
        ..isArchived = false
        ..isDefault = false;

      expect(model.toEntity().id, 12);
    });
  });

  group('budget mapper', () {
    test('stores the month as yyyymm and reads it back', () {
      final budget = aBudget(
        categoryId: 5,
        month: const YearMonth(year: 2026, month: 11),
        limitMinor: 25000,
      );

      final model = budget.toModel();

      expect(model.categoryId, 5);
      expect(model.monthKey, 202611);
      expect(model.limitMinor, 25000);
      expect(model.toEntity(), budget);
    });

    test('month keys sort in calendar order across years', () {
      expect(
        MonthKey.of(const YearMonth(year: 2026, month: 12)),
        lessThan(MonthKey.of(const YearMonth(year: 2027, month: 1))),
      );
      expect(MonthKey.decode(202701), const YearMonth(year: 2027, month: 1));
    });

    test('a stored model maps the limit to money', () {
      final model = BudgetModel()
        ..categoryId = 1
        ..monthKey = 202603
        ..limitMinor = 99;

      expect(model.toEntity().monthlyLimit, const Money(99));
    });
  });
}
