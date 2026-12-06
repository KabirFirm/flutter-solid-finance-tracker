import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/domain/combine_latest.dart';
import '../../../../core/domain/money.dart';
import '../../../../core/domain/transaction_type.dart';
import '../../../../core/domain/year_month.dart';
import '../../../../core/presentation/error_message.dart';
import '../../../categories/domain/repositories/category_repository.dart';
import '../../domain/repositories/budget_repository.dart';
import '../../domain/usecases/copy_budgets_from_previous_month.dart';
import '../../domain/usecases/set_budget.dart';
import '../../domain/usecases/watch_budget_progress.dart';
import 'budgets_state.dart';

/// Budgets of the selected month. Setting and copying go through use cases
/// (they carry rules); removing goes straight to the repository.
class BudgetsCubit extends Cubit<BudgetsState> {
  BudgetsCubit(
    this._watchProgress,
    this._setBudget,
    this._copyBudgets,
    this._budgets,
    this._categories,
  ) : super(const BudgetsState.loading());

  final WatchBudgetProgress _watchProgress;
  final SetBudget _setBudget;
  final CopyBudgetsFromPreviousMonth _copyBudgets;
  final BudgetRepository _budgets;
  final CategoryReader _categories;
  StreamSubscription<BudgetsState>? _subscription;
  YearMonth? _month;

  /// Watches [month]. Asking for the month already shown does nothing.
  void watchMonth(YearMonth month) {
    if (month == _month) return;
    _month = month;
    unawaited(_subscription?.cancel());
    _subscription =
        combineLatest2(_watchProgress(month), _categories.watchAll(), (
          progress,
          categories,
        ) {
          final budgeted = {for (final p in progress) p.category.id};
          final unbudgeted = categories
              .where((c) => c.type == TransactionType.expense)
              .where((c) => !budgeted.contains(c.id))
              .toList();
          return progress.isEmpty
              ? BudgetsState.empty(unbudgetedCategories: unbudgeted)
              : BudgetsState.loaded(
                  progress: progress,
                  unbudgetedCategories: unbudgeted,
                );
        }).listen(
          emit,
          onError: (Object error) =>
              emit(BudgetsState.failure(errorMessageOf(error))),
        );
  }

  /// Returns an error message, or null when saved.
  Future<String?> setLimit(int categoryId, Money limit) => _run(
    () =>
        _setBudget(categoryId: categoryId, month: _month!, monthlyLimit: limit),
  );

  /// Returns an error message, or null when removed.
  Future<String?> remove(int categoryId) =>
      _run(() => _budgets.delete(categoryId: categoryId, month: _month!));

  /// Returns the message to show after copying.
  Future<String> copyFromPreviousMonth() async {
    try {
      final (:copied, :skipped) = await _copyBudgets(_month!);
      if (copied == 0 && skipped == 0) {
        return 'Last month has no budgets to copy';
      }
      final copiedText =
          'Copied $copied budget${copied == 1 ? '' : 's'} from last month';
      return skipped == 0
          ? copiedText
          : '$copiedText; skipped $skipped for categories no longer in use';
    } catch (error) {
      return errorMessageOf(error);
    }
  }

  Future<String?> _run(Future<void> Function() action) async {
    try {
      await action();
      return null;
    } catch (error) {
      return errorMessageOf(error);
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
