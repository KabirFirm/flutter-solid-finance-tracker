import 'package:flutter_test/flutter_test.dart';
import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/year_month.dart';
import 'package:personal_finance_management/features/budgets/domain/entities/budget.dart';
import 'package:personal_finance_management/features/budgets/domain/usecases/watch_budget_progress.dart';

import '../../../fakes/in_memory_budget_repository.dart';
import '../../../fakes/in_memory_category_repository.dart';
import '../../../fakes/in_memory_transaction_repository.dart';
import '../../../helpers/test_data.dart';

void main() {
  const march = YearMonth(year: 2026, month: 3);

  test('reports spending against each budget for the month', () async {
    final budgets = InMemoryBudgetRepository();
    final categories = InMemoryCategoryRepository();
    final transactions = InMemoryTransactionRepository();
    final rent = await categories.save(aCategory(name: 'Rent'));
    final dining = await categories.save(aCategory(name: 'Dining'));
    final archived = await categories.save(
      aCategory(name: 'Old', isArchived: true),
    );
    await budgets.upsert(Budget(categoryId: rent, limit: const Money(100000)));
    await budgets.upsert(Budget(categoryId: dining, limit: const Money(5000)));
    await budgets.upsert(Budget(categoryId: archived, limit: const Money(1)));
    await transactions.save(
      aTransaction(amountMinor: 6000, categoryId: dining),
    );
    await transactions.save(
      aTransaction(
        amountMinor: 4000,
        categoryId: dining,
        date: DateTime(2026, 2, 1),
      ),
    );

    final progress = await WatchBudgetProgress(
      budgets,
      categories,
      transactions,
    )(march).first;

    expect(progress.map((p) => p.category.name), ['Dining', 'Rent']);
    final diningProgress = progress.first;
    expect(diningProgress.spent, const Money(6000));
    expect(diningProgress.isOverBudget, isTrue);
    expect(diningProgress.remaining, const Money(-1000));
    expect(progress.last.spent, Money.zero);
    expect(progress.last.usedRatio, 0);
  });
}
