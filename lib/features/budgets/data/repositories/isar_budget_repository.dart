import 'package:isar_community/isar.dart';

import '../../../../core/data/storage_guard.dart';
import '../../domain/entities/budget.dart';
import '../../domain/repositories/budget_repository.dart';
import '../models/budget_model.dart';

class IsarBudgetRepository implements BudgetRepository {
  IsarBudgetRepository(this._isar);

  final Isar _isar;

  IsarCollection<BudgetModel> get _budgets => _isar.budgetModels;

  @override
  Stream<List<Budget>> watchAll() => _budgets
      .where()
      .watch(fireImmediately: true)
      .map((models) => models.map((model) => model.toEntity()).toList())
      .guardStorage();

  @override
  Future<void> upsert(Budget budget) =>
      guardStorage(() => _isar.writeTxn(() => _budgets.put(budget.toModel())));

  @override
  Future<void> deleteForCategory(int categoryId) => guardStorage(
    () => _isar.writeTxn(() => _budgets.deleteByCategoryId(categoryId)),
  );
}
