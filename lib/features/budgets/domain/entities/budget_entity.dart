import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/money.dart';
import '../../../../core/domain/year_month.dart';

part 'budget_entity.freezed.dart';

/// A spending limit for one expense category in one month.
///
/// A category has at most one budget per month, so ([categoryId], [month])
/// is the natural key and the entity needs no separate id.
@freezed
abstract class BudgetEntity with _$BudgetEntity {
  const factory BudgetEntity({
    required int categoryId,
    required YearMonth month,
    required Money monthlyLimit,
  }) = _BudgetEntity;
}
