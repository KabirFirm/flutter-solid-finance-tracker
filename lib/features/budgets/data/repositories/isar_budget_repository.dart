import 'package:isar_community/isar.dart';

import '../../../../core/data/storage_guard.dart';
import '../../../../core/domain/year_month.dart';
import '../../domain/entities/budget_entity.dart';
import '../../domain/repositories/budget_repository.dart';
import '../mappers/budget_mapper.dart';
import '../models/budget_model.dart';

class IsarBudgetRepository implements BudgetRepository {
  IsarBudgetRepository(this._isar);

  final Isar _isar;

  IsarCollection<BudgetModel> get _budgets => _isar.budgetModels;

  @override
  Stream<List<BudgetEntity>> watchForMonth(YearMonth month) =>
      guardStorageStream(
        () => _budgets
            .where()
            .monthKeyEqualTo(MonthKey.of(month))
            .watch(fireImmediately: true)
            .map((models) => models.map((model) => model.toEntity()).toList()),
      );

  @override
  Future<void> upsert(BudgetEntity budget) =>
      guardStorage(() => _isar.writeTxn(() => _budgets.put(budget.toModel())));

  @override
  Future<void> delete({required int categoryId, required YearMonth month}) =>
      guardStorage(
        () => _isar.writeTxn(
          () => _budgets.deleteByCategoryIdMonthKey(
            categoryId,
            MonthKey.of(month),
          ),
        ),
      );
}
