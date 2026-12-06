import 'package:isar_community/isar.dart';

import '../../../../core/domain/money.dart';
import '../../../../core/domain/year_month.dart';
import '../../domain/entities/budget_entity.dart';

part 'budget_model.g.dart';

/// How a budget is stored in Isar.
///
/// The month is stored as one number, `yyyymm`, so (category, month) can be
/// a unique composite index. Because the index replaces on conflict, `put`
/// is an upsert.
@collection
class BudgetModel {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true, composite: [CompositeIndex('monthKey')])
  late int categoryId;

  @Index()
  late int monthKey;

  late int limitMinor;

  BudgetEntity toEntity() => BudgetEntity(
    categoryId: categoryId,
    month: monthFromKey(monthKey),
    monthlyLimit: Money(limitMinor),
  );

  static int keyFor(YearMonth month) => month.year * 100 + month.month;

  static YearMonth monthFromKey(int key) =>
      YearMonth(year: key ~/ 100, month: key % 100);
}

extension BudgetToModel on BudgetEntity {
  BudgetModel toModel() => BudgetModel()
    ..categoryId = categoryId
    ..monthKey = BudgetModel.keyFor(month)
    ..limitMinor = monthlyLimit.minorUnits;
}
