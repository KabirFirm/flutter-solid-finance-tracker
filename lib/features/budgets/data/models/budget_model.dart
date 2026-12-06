import 'package:isar_community/isar.dart';

part 'budget_model.g.dart';

/// How a budget is stored in Isar. Schema only; conversion lives in
/// `budget_mapper.dart`.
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
}
