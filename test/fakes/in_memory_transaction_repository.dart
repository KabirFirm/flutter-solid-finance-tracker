import 'package:personal_finance_management/core/domain/date_range.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_entity.dart';
import 'package:personal_finance_management/features/transactions/domain/repositories/transaction_repository.dart';

import 'in_memory_store.dart';

class InMemoryTransactionRepository implements TransactionRepository {
  final _store = InMemoryStore<TransactionEntity>();

  @override
  Stream<List<TransactionEntity>> watchInRange(DateRange range) => _store.watch(
    () =>
        _store.items.values
            .where((transaction) => range.contains(transaction.transactionDate))
            .toList()
          ..sort((a, b) {
            final byDate = b.transactionDate.compareTo(a.transactionDate);
            return byDate != 0 ? byDate : b.id!.compareTo(a.id!);
          }),
  );

  @override
  Future<TransactionEntity?> getById(int id) async => _store.items[id];

  @override
  Future<int> save(TransactionEntity transaction) async {
    final id = transaction.id ?? _store.nextId();
    _store
      ..reserveId(id)
      ..items[id] = transaction.copyWith(id: id)
      ..notify();
    return id;
  }

  @override
  Future<void> delete(int id) async {
    if (_store.items.remove(id) != null) _store.notify();
  }
}
