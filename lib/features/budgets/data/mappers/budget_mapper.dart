import '../../../../core/domain/money.dart';
import '../../../../core/domain/year_month.dart';
import '../../domain/entities/budget_entity.dart';
import '../models/budget_model.dart';

/// Encodes a month as the `yyyymm` number stored in [BudgetModel.monthKey].
abstract final class MonthKey {
  static int of(YearMonth month) => month.year * 100 + month.month;

  static YearMonth decode(int key) =>
      YearMonth(year: key ~/ 100, month: key % 100);
}

/// Converts between the stored [BudgetModel] and the domain entity.
extension BudgetModelMapper on BudgetModel {
  BudgetEntity toEntity() => BudgetEntity(
    categoryId: categoryId,
    month: MonthKey.decode(monthKey),
    monthlyLimit: Money(limitMinor),
  );
}

extension BudgetEntityMapper on BudgetEntity {
  /// The Isar id is left to auto-increment: budgets are identified by
  /// (category, month), and the unique index replaces any existing row.
  BudgetModel toModel() => BudgetModel()
    ..categoryId = categoryId
    ..monthKey = MonthKey.of(month)
    ..limitMinor = monthlyLimit.minorUnits;
}
