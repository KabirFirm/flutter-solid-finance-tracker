import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/app_exception.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/features/budgets/domain/calculators/budget_utilization_calculator.dart';
import 'package:personal_finance_management/features/budgets/domain/entities/budget_progress.dart';
import 'package:personal_finance_management/features/budgets/domain/usecases/copy_budgets_from_previous_month.dart';
import 'package:personal_finance_management/features/budgets/domain/usecases/set_budget.dart';
import 'package:personal_finance_management/features/budgets/domain/usecases/watch_budget_progress.dart';

import '../../../fakes/in_memory_budget_repository.dart';
import '../../../fakes/in_memory_category_repository.dart';
import '../../../fakes/in_memory_transaction_repository.dart';
import '../../../helpers/test_data.dart';

void main() {
  group('BudgetProgress', () {
    test('within budget', () {
      final progress = BudgetProgress(
        category: aCategory(),
        limit: const Money(10000),
        spent: const Money(2500),
      );

      expect(progress.utilization, 0.25);
      expect(progress.remaining, const Money(7500));
      expect(progress.isOverBudget, isFalse);
    });

    test('over budget', () {
      final progress = BudgetProgress(
        category: aCategory(),
        limit: const Money(10000),
        spent: const Money(12000),
      );

      expect(progress.utilization, 1.2);
      expect(progress.remaining, const Money(-2000));
      expect(progress.isOverBudget, isTrue);
    });

    test('exactly at the limit is not over', () {
      final progress = BudgetProgress(
        category: aCategory(),
        limit: const Money(100),
        spent: const Money(100),
      );

      expect(progress.isOverBudget, isFalse);
    });
  });

  group('BudgetUtilizationCalculator', () {
    test('pairs budgets with spending, skips archived, sorts by name', () {
      final progress = const BudgetUtilizationCalculator().calculate(
        budgets: [
          aBudget(categoryId: 1, limitMinor: 1000),
          aBudget(categoryId: 2, limitMinor: 500),
          aBudget(categoryId: 3),
          aBudget(categoryId: 4),
        ],
        categoriesById: {
          1: aCategory(id: 1, name: 'Rent'),
          2: aCategory(id: 2, name: 'dining'),
          3: aCategory(id: 3, name: 'Old', isArchived: true),
        },
        spentByCategory: {2: const Money(700)},
      );

      expect(progress.map((p) => (p.category.name, p.spent.minorUnits)), [
        ('dining', 700),
        ('Rent', 0),
      ]);
    });
  });

  group('SetBudget', () {
    test('accepts only active expense categories', () {
      expect(SetBudget.accepts(aCategory()), isTrue);
      expect(
        SetBudget.accepts(aCategory(type: TransactionType.income)),
        isFalse,
      );
      expect(SetBudget.accepts(aCategory(isArchived: true)), isFalse);
    });

    late InMemoryBudgetRepository budgets;
    late InMemoryCategoryRepository categories;
    late SetBudget setBudget;

    setUp(() {
      budgets = InMemoryBudgetRepository();
      categories = InMemoryCategoryRepository();
      setBudget = SetBudget(budgets, categories);
    });

    test('stores the budget for that month', () async {
      final rent = await categories.save(aCategory(name: 'Rent'));

      await setBudget(
        categoryId: rent,
        month: march2026,
        monthlyLimit: const Money(90000),
      );

      expect(await budgets.watchForMonth(march2026).first, [
        aBudget(categoryId: rent, limitMinor: 90000),
      ]);
    });

    test(
      'reports a non-positive limit and a wrong category together',
      () async {
        final salary = await categories.save(
          aCategory(name: 'Salary', type: TransactionType.income),
        );

        await expectLater(
          setBudget(
            categoryId: salary,
            month: march2026,
            monthlyLimit: Money.zero,
          ),
          throwsA(
            isA<ValidationException>().having(
              (e) => e.issues.map((issue) => issue.field),
              'fields',
              [BudgetFields.monthlyLimit, BudgetFields.category],
            ),
          ),
        );
        expect(await budgets.watchForMonth(march2026).first, isEmpty);
      },
    );

    test('rejects unknown and archived categories', () async {
      final archived = await categories.save(aCategory(isArchived: true));

      for (final id in [archived, 999]) {
        await expectLater(
          setBudget(
            categoryId: id,
            month: march2026,
            monthlyLimit: const Money(1),
          ),
          throwsA(isA<ValidationException>()),
        );
      }
    });
  });

  group('CopyBudgetsFromPreviousMonth', () {
    late InMemoryBudgetRepository budgets;
    late InMemoryCategoryRepository categories;
    late CopyBudgetsFromPreviousMonth copyBudgets;
    final april = march2026.next();

    setUp(() {
      budgets = InMemoryBudgetRepository();
      categories = InMemoryCategoryRepository();
      copyBudgets = CopyBudgetsFromPreviousMonth(
        budgets,
        SetBudget(budgets, categories),
      );
    });

    test('copies missing budgets and keeps ones already set', () async {
      final rent = await categories.save(aCategory(name: 'Rent'));
      final dining = await categories.save(aCategory(name: 'Dining'));
      await budgets.upsert(aBudget(categoryId: rent, limitMinor: 100));
      await budgets.upsert(aBudget(categoryId: dining, limitMinor: 200));
      await budgets.upsert(
        aBudget(categoryId: dining, month: april, limitMinor: 999),
      );

      final result = await copyBudgets(april);

      expect(result, (copied: 1, skipped: 0));
      expect(
        await budgets.watchForMonth(april).first,
        unorderedEquals([
          aBudget(categoryId: rent, month: april, limitMinor: 100),
          aBudget(categoryId: dining, month: april, limitMinor: 999),
        ]),
      );
    });

    test('skips budgets whose category was archived or deleted', () async {
      final rent = await categories.save(aCategory(name: 'Rent'));
      final archived = await categories.save(aCategory(name: 'Gym'));
      await budgets.upsert(aBudget(categoryId: rent));
      await budgets.upsert(aBudget(categoryId: archived));
      await budgets.upsert(aBudget(categoryId: 999));
      await categories.archive(archived);

      final result = await copyBudgets(april);

      expect(result, (copied: 1, skipped: 2));
      expect(
        (await budgets.watchForMonth(april).first).map((b) => b.categoryId),
        [rent],
      );
    });

    test('copies nothing when last month has no budgets', () async {
      expect(await copyBudgets(march2026), (copied: 0, skipped: 0));
    });
  });

  group('WatchBudgetProgress', () {
    test("tracks the month's spending against its budgets", () async {
      final budgets = InMemoryBudgetRepository();
      final categories = InMemoryCategoryRepository();
      final transactions = InMemoryTransactionRepository();
      final dining = await categories.save(aCategory(name: 'Dining'));
      await budgets.upsert(aBudget(categoryId: dining, limitMinor: 5000));
      await budgets.upsert(
        aBudget(categoryId: dining, month: march2026.next(), limitMinor: 1),
      );
      await transactions.save(
        aTransaction(amountMinor: 6000, categoryId: dining),
      );
      await transactions.save(
        aTransaction(
          amountMinor: 4000,
          categoryId: dining,
          transactionDate: DateTime(2026, 2, 1),
        ),
      );

      final progress = await WatchBudgetProgress(
        budgets,
        categories,
        transactions,
      )(march2026).first;

      expect(progress.single.limit, const Money(5000));
      expect(progress.single.spent, const Money(6000));
      expect(progress.single.isOverBudget, isTrue);
    });
  });
}
