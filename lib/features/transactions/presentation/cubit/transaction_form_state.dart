import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/transaction_type.dart';
import '../../../categories/domain/entities/category.dart';

part 'transaction_form_state.freezed.dart';

enum TransactionFormStatus { loading, editing, saving, saved, notFound }

@freezed
abstract class TransactionFormState with _$TransactionFormState {
  const TransactionFormState._();

  const factory TransactionFormState({
    @Default(TransactionFormStatus.loading) TransactionFormStatus status,
    int? id,
    @Default(TransactionType.expense) TransactionType type,
    @Default('') String amountText,
    int? categoryId,
    required DateTime date,
    required DateTime latestAllowedDate,
    @Default('') String note,

    /// Categories that can be picked, of both types.
    @Default([]) List<Category> categories,
    String? amountError,
    String? errorMessage,
  }) = _TransactionFormState;

  bool get isEditing => id != null;

  List<Category> get categoriesForType =>
      categories.where((category) => category.type == type).toList();
}
