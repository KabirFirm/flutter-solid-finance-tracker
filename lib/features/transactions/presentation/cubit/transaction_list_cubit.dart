import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/domain/transaction_type.dart';
import '../../../../core/domain/year_month.dart';
import '../../../../core/presentation/error_message.dart';
import '../../../categories/domain/entities/category_entity.dart';
import '../../../categories/domain/repositories/category_repository.dart';
import '../../domain/calculators/income_expense_calculator.dart';
import '../../domain/entities/categorized_transaction.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/entities/transaction_filter.dart';
import '../../domain/repositories/transaction_repository.dart';
import 'transaction_list_state.dart';

/// The month's transactions, filtered, searched and grouped by day; delete
/// and undo.
///
/// Listing and deleting carry no business rules, so this cubit uses the
/// repository interfaces directly rather than a pass-through use case.
///
/// Categories are watched once; only the transaction query is replaced
/// when the month or a filter changes, and asking for what is already
/// shown does nothing.
class TransactionListCubit extends Cubit<TransactionListState> {
  TransactionListCubit(
    this._reader,
    this._writer,
    this._categories, [
    this._calculator = const IncomeExpenseCalculator(),
  ]) : super(const TransactionListState());

  final TransactionReader _reader;
  final TransactionWriter _writer;
  final CategoryReader _categories;
  final IncomeExpenseCalculator _calculator;

  StreamSubscription<List<CategoryEntity>>? _categorySubscription;
  StreamSubscription<List<TransactionEntity>>? _transactionSubscription;
  TransactionFilter? _activeFilter;
  YearMonth? _month;
  List<TransactionEntity>? _transactions;

  void watchMonth(YearMonth month) {
    _month = month;
    _categorySubscription ??= _categories
        .watchAll(includeArchived: true)
        .listen((categories) {
          emit(state.copyWith(categories: categories));
          _refreshView();
        }, onError: _onError);
    _query();
  }

  /// Pass null to show both income and expenses. A category filter of the
  /// other type is cleared.
  void filterByType(TransactionType? type) {
    final category = _categoryById(state.categoryId);
    final keepCategory =
        category == null || type == null || category.type == type;
    emit(
      state.copyWith(
        type: type,
        categoryId: keepCategory ? state.categoryId : null,
      ),
    );
    _query();
  }

  /// Pass null to show every category.
  void filterByCategory(int? categoryId) {
    emit(state.copyWith(categoryId: categoryId));
    _query();
  }

  /// Shows only transactions whose title or description contains [text].
  /// Surrounding spaces are ignored, so typing a space does not re-query.
  void search(String text) {
    emit(state.copyWith(search: text));
    _query();
  }

  void clearFilters() {
    emit(state.copyWith(type: null, categoryId: null, search: ''));
    _query();
  }

  /// Returns an error message, or null when the transaction was deleted.
  Future<String?> delete(TransactionEntity transaction) =>
      _run(() => _writer.delete(transaction.id!));

  /// Puts back a transaction removed with [delete] (the "Undo" action).
  Future<String?> restore(TransactionEntity transaction) =>
      _run(() => _writer.save(transaction));

  void _query() {
    final month = _month;
    if (month == null) return;
    final filter = TransactionFilter.month(
      month,
      type: state.type,
      categoryId: state.categoryId,
      search: state.search,
    );
    if (filter == _activeFilter) return;
    _activeFilter = filter;
    unawaited(_transactionSubscription?.cancel());
    _transactionSubscription = _reader.watch(filter).listen((transactions) {
      _transactions = transactions;
      _refreshView();
    }, onError: _onError);
  }

  void _refreshView() {
    final transactions = _transactions;
    if (transactions == null) return;
    emit(state.copyWith(view: _viewOf(transactions)));
  }

  void _onError(Object error) => emit(
    state.copyWith(view: TransactionListView.failure(errorMessageOf(error))),
  );

  Future<String?> _run(Future<Object?> Function() action) async {
    try {
      await action();
      return null;
    } catch (error) {
      return errorMessageOf(error);
    }
  }

  CategoryEntity? _categoryById(int? id) {
    if (id == null) return null;
    for (final category in state.categories) {
      if (category.id == id) return category;
    }
    return null;
  }

  TransactionListView _viewOf(List<TransactionEntity> transactions) {
    if (transactions.isEmpty) {
      return TransactionListView.empty(filtered: state.hasActiveFilter);
    }
    final categoriesById = {for (final c in state.categories) c.id: c};
    // Transactions arrive newest first, so each day's entries are adjacent.
    final itemsByDay = <DateTime, List<CategorizedTransaction>>{};
    for (final transaction in transactions) {
      final date = transaction.transactionDate;
      final day = DateTime(date.year, date.month, date.day);
      (itemsByDay[day] ??= []).add(
        CategorizedTransaction(
          transaction: transaction,
          category: categoriesById[transaction.categoryId],
        ),
      );
    }
    return TransactionListView.loaded(
      days: [
        for (final MapEntry(key: day, value: items) in itemsByDay.entries)
          TransactionDay(day: day, items: items),
      ],
      totals: _calculator.totals(transactions),
    );
  }

  @override
  Future<void> close() async {
    await _categorySubscription?.cancel();
    await _transactionSubscription?.cancel();
    return super.close();
  }
}
