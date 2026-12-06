import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../categories/domain/entities/category_entity.dart';
import '../../domain/entities/budget_progress.dart';

part 'budgets_state.freezed.dart';

@freezed
sealed class BudgetsState with _$BudgetsState {
  const factory BudgetsState.loading() = BudgetsLoading;

  /// No budgets this month. [unbudgetedCategories] are the expense
  /// categories a budget can be added for.
  const factory BudgetsState.empty({
    required List<CategoryEntity> unbudgetedCategories,
  }) = BudgetsEmpty;

  const factory BudgetsState.loaded({
    required List<BudgetProgress> progress,

    /// Expense categories that have no budget yet.
    required List<CategoryEntity> unbudgetedCategories,
  }) = BudgetsLoaded;

  const factory BudgetsState.failure(String message) = BudgetsFailure;
}
