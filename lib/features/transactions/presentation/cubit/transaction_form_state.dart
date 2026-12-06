import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/transaction_type.dart';
import '../../../categories/domain/entities/category_entity.dart';

part 'transaction_form_state.freezed.dart';

enum TransactionFormStatus { loading, editing, saving, saved, notFound }

@freezed
abstract class TransactionFormState with _$TransactionFormState {
  const TransactionFormState._();

  const factory TransactionFormState({
    @Default(TransactionFormStatus.loading) TransactionFormStatus status,
    int? id,
    @Default(TransactionType.expense) TransactionType type,
    @Default('') String title,
    @Default('') String amountText,
    int? categoryId,
    required DateTime transactionDate,
    required DateTime latestAllowedDate,
    @Default('') String description,

    /// Categories that can be picked, of both types.
    @Default([]) List<CategoryEntity> categories,

    /// Messages keyed by `TransactionFields` names.
    @Default({}) Map<String, String> fieldErrors,

    /// A problem not tied to one field, e.g. a storage failure.
    String? errorMessage,
  }) = _TransactionFormState;

  bool get isEditing => id != null;

  List<CategoryEntity> get categoriesForType =>
      categories.where((category) => category.type == type).toList();

  String? errorFor(String field) => fieldErrors[field];
}
