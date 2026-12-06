import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/domain/app_exception.dart';
import '../../../../core/domain/clock.dart';
import '../../../../core/domain/money.dart';
import '../../../../core/domain/transaction_type.dart';
import '../../../../core/presentation/error_message.dart';
import '../../../categories/domain/repositories/category_repository.dart';
import '../../domain/entities/transaction_input.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../../domain/usecases/save_transaction.dart';
import '../../domain/validation/transaction_fields.dart';
import 'transaction_form_state.dart';

/// State of the add / edit transaction form.
///
/// It only turns text into values and maps validation issues to fields;
/// the business rules live in the domain's `TransactionValidator`.
class TransactionFormCubit extends Cubit<TransactionFormState> {
  TransactionFormCubit(
    this._saveTransaction,
    this._reader,
    this._categories,
    Clock clock,
  ) : super(_initialState(clock.now()));

  final SaveTransaction _saveTransaction;
  final TransactionReader _reader;
  final CategoryReader _categories;

  static TransactionFormState _initialState(DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    return TransactionFormState(
      transactionDate: today,
      latestAllowedDate: today,
    );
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
          title: transaction?.title ?? '',
          amountText: transaction?.amount.toInputString() ?? '',
          categoryId: transaction?.categoryId,
          transactionDate:
              transaction?.transactionDate ?? state.transactionDate,
          description: transaction?.description ?? '',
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
    emit(
      state.copyWith(
        type: type,
        categoryId: null,
        fieldErrors: _without(TransactionFields.category),
      ),
    );
  }

  void titleChanged(String title) => emit(
    state.copyWith(
      title: title,
      fieldErrors: _without(TransactionFields.title),
    ),
  );

  void amountChanged(String text) => emit(
    state.copyWith(
      amountText: text,
      fieldErrors: _without(TransactionFields.amount),
    ),
  );

  void categoryChanged(int categoryId) => emit(
    state.copyWith(
      categoryId: categoryId,
      fieldErrors: _without(TransactionFields.category),
    ),
  );

  void dateChanged(DateTime date) => emit(
    state.copyWith(
      transactionDate: date,
      fieldErrors: _without(TransactionFields.transactionDate),
    ),
  );

  void descriptionChanged(String description) => emit(
    state.copyWith(
      description: description,
      fieldErrors: _without(TransactionFields.description),
    ),
  );

  Future<void> submit() async {
    // Only input format is checked here; business rules are the domain's.
    final amount = Money.tryParse(state.amountText);
    final categoryId = state.categoryId;
    final formatErrors = {
      if (amount == null)
        TransactionFields.amount: 'Enter an amount such as 12.50',
      if (categoryId == null) TransactionFields.category: 'Choose a category.',
    };
    if (formatErrors.isNotEmpty) {
      emit(state.copyWith(fieldErrors: formatErrors));
      return;
    }
    emit(
      state.copyWith(
        status: TransactionFormStatus.saving,
        fieldErrors: const {},
        errorMessage: null,
      ),
    );
    try {
      await _saveTransaction(
        TransactionInput(
          id: state.id,
          title: state.title,
          amount: amount!,
          type: state.type,
          categoryId: categoryId!,
          description: state.description,
          transactionDate: state.transactionDate,
        ),
      );
      emit(state.copyWith(status: TransactionFormStatus.saved));
    } on ValidationException catch (error) {
      emit(
        state.copyWith(
          status: TransactionFormStatus.editing,
          fieldErrors: {
            for (final issue in error.issues.reversed)
              issue.field: issue.message,
          },
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: TransactionFormStatus.editing,
          errorMessage: errorMessageOf(error),
        ),
      );
    }
  }

  Map<String, String> _without(String field) =>
      Map<String, String>.of(state.fieldErrors)..remove(field);
}
