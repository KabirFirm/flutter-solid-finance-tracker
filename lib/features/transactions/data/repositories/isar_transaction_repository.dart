import 'package:isar_community/isar.dart';

import '../../../../core/data/storage_guard.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/entities/transaction_filter.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../mappers/transaction_mapper.dart';
import '../models/transaction_model.dart';

class IsarTransactionRepository implements TransactionRepository {
  IsarTransactionRepository(this._isar);

  final Isar _isar;

  IsarCollection<TransactionModel> get _transactions => _isar.transactionModels;

  @override
  Stream<List<TransactionEntity>> watch(TransactionFilter filter) =>
      guardStorageStream(
        () => _transactions
            .filter()
            .transactionDateBetween(
              filter.range.start,
              filter.range.end,
              includeUpper: false,
            )
            .optional(
              filter.type != null,
              (query) => query.and().typeEqualTo(filter.type!),
            )
            .optional(
              filter.categoryId != null,
              (query) => query.and().categoryIdEqualTo(filter.categoryId!),
            )
            .optional(
              filter.search != null,
              (query) => query.and().group(
                (text) => text
                    .titleContains(filter.search!, caseSensitive: false)
                    .or()
                    .descriptionContains(filter.search!, caseSensitive: false),
              ),
            )
            .watch(fireImmediately: true)
            .map(_toSortedEntities),
      );

  @override
  Future<TransactionEntity?> getById(int id) =>
      guardStorage(() async => (await _transactions.get(id))?.toEntity());

  @override
  Future<int> save(TransactionEntity transaction) => guardStorage(
    () => _isar.writeTxn(() => _transactions.put(transaction.toModel())),
  );

  @override
  Future<void> delete(int id) =>
      guardStorage(() => _isar.writeTxn(() => _transactions.delete(id)));

  /// Newest transaction date first, then highest id first. Isar cannot sort
  /// by its `Id` field, so the ordering is applied here.
  static List<TransactionEntity> _toSortedEntities(
    List<TransactionModel> models,
  ) => models.map((model) => model.toEntity()).toList()
    ..sort((a, b) {
      final byDate = b.transactionDate.compareTo(a.transactionDate);
      return byDate != 0 ? byDate : b.id!.compareTo(a.id!);
    });
}
