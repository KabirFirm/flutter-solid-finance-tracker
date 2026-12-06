import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/money.dart';
import '../../../categories/domain/entities/category_entity.dart';

part 'budget_progress.freezed.dart';

/// How much of a budget has been used.
@freezed
abstract class BudgetProgress with _$BudgetProgress {
  const BudgetProgress._();

  const factory BudgetProgress({
    required CategoryEntity category,
    required Money limit,
    required Money spent,
  }) = _BudgetProgress;

  /// Negative when the budget is exceeded.
  Money get remaining => limit - spent;

  /// Spent as a fraction of the limit; above 1 when exceeded.
  double get utilization => spent.ratioOf(limit);

  bool get isOverBudget => spent > limit;
}
