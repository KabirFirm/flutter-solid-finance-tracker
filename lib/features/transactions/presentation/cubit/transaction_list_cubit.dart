import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/domain/app_exception.dart';
import '../../../../core/domain/combine_latest.dart';
import '../../../../core/domain/year_month.dart';
import '../../../../core/presentation/error_message.dart';
import '../../../categories/domain/entities/category_entity.dart';
import '../../../categories/domain/repositories/category_repository.dart';
import '../../domain/calculators/income_expense_calculator.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/entities/transaction_filter.dart';
import '../../domain/repositories/transaction_repository.dart';
import 'transaction_list_state.dart';

/// The month's transactions, grouped by day.
///
/// Listing and deleting have no business rules, so this cubit talks to the
/// repositories directly instead of going through use cases.
class TransactionListCubit extends Cubit<TransactionListState> {
  TransactionListCubit(
    this._reader,
    this._writer,
    this._categories, [
    this._calculator = const IncomeExpenseCalculator(),
  ]) : super(const TransactionListState.loading());

  final TransactionReader _reader;
  final TransactionWriter _writer;
  final CategoryReader _categories;
  final IncomeExpenseCalculator _calculator;
  StreamSubscription<TransactionListState>? _subscription;

  void watchMonth(YearMonth month) {
    _subscription?.cancel();
    _subscription =
        combineLatest2(
          _reader.watch(TransactionFilter.month(month)),
          _categories.watchAll(includeArchived: true),
          _toLoadedState,
        ).listen(
          emit,
          onError: (Object error) =>
              emit(TransactionListState.failure(errorMessageOf(error))),
        );
  }

  /// Returns an error message, or null when the transaction was deleted.
  Future<String?> delete(TransactionEntity transaction) =>
      _run(() => _writer.delete(transaction.id!));

  /// Puts back a transaction removed with [delete] (the "Undo" action).
  Future<String?> restore(TransactionEntity transaction) =>
      _run(() => _writer.save(transaction));

  Future<String?> _run(Future<Object?> Function() action) async {
    try {
      await action();
      return null;
    } on AppException catch (error) {
      return error.message;
    }
  }

  TransactionListState _toLoadedState(
    List<TransactionEntity> transactions,
    List<CategoryEntity> categories,
  ) {
    final categoriesById = {for (final c in categories) c.id: c};
    // Transactions arrive newest first, so each day's entries are adjacent.
    final itemsByDay = <DateTime, List<TransactionListItem>>{};
    for (final transaction in transactions) {
      final date = transaction.transactionDate;
      final day = DateTime(date.year, date.month, date.day);
      (itemsByDay[day] ??= []).add(
        TransactionListItem(
          transaction: transaction,
          category: categoriesById[transaction.categoryId],
        ),
      );
    }
    return TransactionListState.loaded(
      days: [
        for (final MapEntry(key: day, value: items) in itemsByDay.entries)
          TransactionDay(day: day, items: items),
      ],
      totals: _calculator.totals(transactions),
    );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
