import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/domain/app_exception.dart';
import '../../../../core/domain/clock.dart';
import '../../../../core/domain/money.dart';
import '../../../../core/domain/transaction_type.dart';
import '../../../../core/presentation/error_message.dart';
import '../../../categories/domain/repositories/category_repository.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../../domain/usecases/save_transaction.dart';
import 'transaction_form_state.dart';

/// State of the add / edit transaction form.
///
/// It only turns text into values; the business rules live in
/// [SaveTransaction].
class TransactionFormCubit extends Cubit<TransactionFormState> {
  TransactionFormCubit(
    this._saveTransaction,
    this._reader,
    this._categories,
    Clock clock,
  ) : super(_initialState(clock.now()));

  final SaveTransaction _saveTransaction;
  final TransactionReader _reader;
  final CategoryRepository _categories;

  static TransactionFormState _initialState(DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    return TransactionFormState(date: today, latestAllowedDate: today);
  }

  /// Loads the categories, and the transaction when [id] is given.
  Future<void> load({int? id}) async {
    try {
      final transaction = id == null ? null : await _reader.getById(id);
      if (id != null && transaction == null) {
        emit(state.copyWith(status: TransactionFormStatus.notFound));
        return;
      }
      final all = await _categories.watchAll(includeArchived: true).first;
      // Archived categories are hidden, except the one already in use.
      final selectable = all
          .where((c) => !c.isArchived || c.id == transaction?.categoryId)
          .toList();
      emit(
        state.copyWith(
          status: TransactionFormStatus.editing,
          categories: selectable,
          id: transaction?.id,
          type: transaction?.type ?? state.type,
          amountText: transaction?.amount.toInputString() ?? '',
          categoryId: transaction?.categoryId,
          date: transaction?.date ?? state.date,
          note: transaction?.note ?? '',
        ),
      );
    } on AppException catch (error) {
      emit(
        state.copyWith(
          status: TransactionFormStatus.editing,
          errorMessage: error.message,
        ),
      );
    }
  }

  void typeChanged(TransactionType type) {
    if (type == state.type) return;
    emit(state.copyWith(type: type, categoryId: null, errorMessage: null));
  }

  void amountChanged(String text) =>
      emit(state.copyWith(amountText: text, amountError: null));

  void categoryChanged(int categoryId) =>
      emit(state.copyWith(categoryId: categoryId, errorMessage: null));

  void dateChanged(DateTime date) => emit(state.copyWith(date: date));

  void noteChanged(String note) => emit(state.copyWith(note: note));

  Future<void> submit() async {
    final amount = Money.tryParse(state.amountText);
    if (amount == null) {
      emit(state.copyWith(amountError: 'Enter an amount such as 12.50'));
      return;
    }
    final categoryId = state.categoryId;
    if (categoryId == null) {
      emit(state.copyWith(errorMessage: 'Choose a category.'));
      return;
    }
    emit(
      state.copyWith(status: TransactionFormStatus.saving, errorMessage: null),
    );
    try {
      await _saveTransaction(
        TransactionEntity(
          id: state.id,
          amount: amount,
          type: state.type,
          categoryId: categoryId,
          date: state.date,
          note: state.note,
        ),
      );
      emit(state.copyWith(status: TransactionFormStatus.saved));
    } catch (error) {
      emit(
        state.copyWith(
          status: TransactionFormStatus.editing,
          errorMessage: errorMessageOf(error),
        ),
      );
    }
  }
}
