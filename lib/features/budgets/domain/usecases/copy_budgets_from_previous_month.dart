import '../../../../core/domain/app_exception.dart';
import '../../../../core/domain/year_month.dart';
import '../repositories/budget_repository.dart';
import 'set_budget.dart';

/// Outcome of [CopyBudgetsFromPreviousMonth].
typedef BudgetCopyResult = ({int copied, int skipped});

/// Starts a month with last month's budgets, so they need not be re-entered.
///
/// Budgets already set for the month are kept. Each copy goes through
/// [SetBudget], so the same rules apply as when setting one by hand: a
/// budget whose category has since been archived, deleted or changed is
/// skipped.
class CopyBudgetsFromPreviousMonth {
  CopyBudgetsFromPreviousMonth(this._budgets, this._setBudget);

  final BudgetReader _budgets;
  final SetBudget _setBudget;

  Future<BudgetCopyResult> call(YearMonth month) async {
    final previous = await _budgets.watchForMonth(month.previous()).first;
    final alreadySet = {
      for (final budget in await _budgets.watchForMonth(month).first)
        budget.categoryId,
    };
    var copied = 0;
    var skipped = 0;
    for (final budget in previous) {
      if (alreadySet.contains(budget.categoryId)) continue;
      try {
        await _setBudget(
          categoryId: budget.categoryId,
          month: month,
          monthlyLimit: budget.monthlyLimit,
        );
        copied++;
      } on ValidationException {
        skipped++;
      }
    }
    return (copied: copied, skipped: skipped);
  }
}
