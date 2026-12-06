import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/money.dart';

part 'budget.freezed.dart';

/// A monthly spending limit for one expense category.
///
/// A category has at most one budget, and it applies to every month, so the
/// category id is the natural key.
@freezed
abstract class Budget with _$Budget {
  const factory Budget({required int categoryId, required Money limit}) =
      _Budget;
}
