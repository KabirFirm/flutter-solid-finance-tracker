import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/money.dart';
import '../../../categories/domain/entities/category_entity.dart';

part 'category_expense.freezed.dart';

/// How much was spent in one category, and its share of all expenses.
@freezed
abstract class CategoryExpense with _$CategoryExpense {
  const factory CategoryExpense({
    required CategoryEntity category,
    required Money amount,

    /// Between 0 and 1.
    required double share,
  }) = _CategoryExpense;
}
