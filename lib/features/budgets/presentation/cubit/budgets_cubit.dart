import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/domain/app_exception.dart';
import '../../../../core/domain/combine_latest.dart';
import '../../../../core/domain/money.dart';
import '../../../../core/domain/transaction_type.dart';
import '../../../../core/domain/year_month.dart';
import '../../../../core/presentation/error_message.dart';
import '../../../categories/domain/repositories/category_repository.dart';
import '../../domain/entities/budget.dart';
import '../../domain/repositories/budget_repository.dart';
import '../../domain/usecases/watch_budget_progress.dart';
import 'budgets_state.dart';

class BudgetsCubit extends Cubit<BudgetsState> {
  BudgetsCubit(this._watchProgress, this._budgets, this._categories)
    : super(const BudgetsState.loading());

  final WatchBudgetProgress _watchProgress;
  final BudgetRepository _budgets;
  final CategoryRepository _categories;
  StreamSubscription<BudgetsState>? _subscription;

  void watchMonth(YearMonth month) {
    _subscription?.cancel();
    _subscription =
        combineLatest2(_watchProgress(month), _categories.watchAll(), (
          progress,
          categories,
        ) {
          final budgeted = {for (final p in progress) p.category.id};
          return BudgetsState.loaded(
            progress: progress,
            unbudgetedCategories: categories
                .where((c) => c.type == TransactionType.expense)
                .where((c) => !budgeted.contains(c.id))
                .toList(),
          );
        }).listen(
          emit,
          onError: (Object error) =>
              emit(BudgetsState.failure(errorMessageOf(error))),
        );
  }

  /// Returns an error message, or null when saved.
  Future<String?> setLimit(int categoryId, Money limit) async {
    if (!limit.isPositive) return 'Limit must be greater than zero.';
    return _run(
      () => _budgets.upsert(Budget(categoryId: categoryId, limit: limit)),
    );
  }

  /// Returns an error message, or null when removed.
  Future<String?> remove(int categoryId) =>
      _run(() => _budgets.deleteForCategory(categoryId));

  Future<String?> _run(Future<void> Function() action) async {
    try {
      await action();
      return null;
    } on AppException catch (error) {
      return error.message;
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
