import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/money.dart';
import '../../../categories/domain/entities/category.dart';

part 'budget_progress.freezed.dart';

/// How much of a budget has been used in a given month.
@freezed
abstract class BudgetProgress with _$BudgetProgress {
  const BudgetProgress._();

  const factory BudgetProgress({
    required Category category,
    required Money limit,
    required Money spent,
  }) = _BudgetProgress;

  /// Negative when the budget is exceeded.
  Money get remaining => limit - spent;

  /// Spent as a fraction of the limit; can be above 1.
  double get usedRatio => spent.ratioOf(limit);

  bool get isOverBudget => spent > limit;
}
