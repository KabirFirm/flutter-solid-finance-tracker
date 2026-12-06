import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/presentation/error_message.dart';
import '../../../categories/domain/repositories/category_repository.dart';
import '../../domain/entities/categorized_transaction.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/repositories/transaction_repository.dart';
import 'transaction_details_state.dart';

/// One transaction, read-only, with delete and undo. Like the list, it has
/// no business rules, so it uses the repository interfaces directly.
class TransactionDetailsCubit extends Cubit<TransactionDetailsState> {
  TransactionDetailsCubit(this._reader, this._writer, this._categories)
    : super(const TransactionDetailsState.loading());

  final TransactionReader _reader;
  final TransactionWriter _writer;
  final CategoryReader _categories;

  /// Loads, or reloads after an edit, transaction [id].
  Future<void> load(int id) async {
    try {
      final transaction = await _reader.getById(id);
      if (transaction == null) {
        emit(const TransactionDetailsState.notFound());
        return;
      }
      final category = await _categories.getById(transaction.categoryId);
      emit(
        TransactionDetailsState.loaded(
          CategorizedTransaction(transaction: transaction, category: category),
        ),
      );
    } catch (error) {
      emit(TransactionDetailsState.failure(errorMessageOf(error)));
    }
  }

  /// Returns an error message, or null once deleted.
  Future<String?> delete() async {
    final current = state;
    if (current is! TransactionDetailsLoaded) return null;
    try {
      await _writer.delete(current.item.transaction.id!);
      emit(TransactionDetailsState.deleted(current.item.transaction));
      return null;
    } catch (error) {
      return errorMessageOf(error);
    }
  }

  /// Puts back a transaction removed with [delete]. Emits nothing, so it
  /// still works from the snackbar after this screen has closed.
  Future<String?> restore(TransactionEntity transaction) async {
    try {
      await _writer.save(transaction);
      return null;
    } catch (error) {
      return errorMessageOf(error);
    }
  }
}
