import 'package:isar_community/isar.dart';

import '../../../../core/domain/money.dart';
import '../../domain/entities/budget.dart';

part 'budget_model.g.dart';

/// How a budget is stored in Isar.
///
/// The unique, replacing index on [categoryId] turns `put` into an upsert.
@collection
class BudgetModel {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late int categoryId;

  late int limitMinor;

  Budget toEntity() => Budget(categoryId: categoryId, limit: Money(limitMinor));
}

extension BudgetToModel on Budget {
  BudgetModel toModel() => BudgetModel()
    ..categoryId = categoryId
    ..limitMinor = limit.minorUnits;
}
