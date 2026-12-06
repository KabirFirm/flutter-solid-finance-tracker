import '../../../../core/domain/date_range.dart';
import '../entities/transaction_entity.dart';

/// Read access to transactions.
///
/// Reports, the dashboard and budgets only ever read, so they depend on this
/// narrow interface rather than on [TransactionRepository].
///
/// Contract shared by every implementation (checked by
/// `test/contracts/transaction_repository_contract.dart`):
/// * `watchInRange` includes transactions dated at `range.start` and excludes
///   those dated at `range.end`.
/// * Results are newest first; transactions on the same date are ordered by
///   id, highest first.
/// * `watchInRange` emits the current result as soon as it is listened to,
///   then again after every change.
/// * `getById` returns null for an unknown id.
abstract interface class TransactionReader {
  Stream<List<TransactionEntity>> watchInRange(DateRange range);

  Future<TransactionEntity?> getById(int id);
}

/// Write access to transactions.
///
/// * `save` inserts when the id is null and returns the new id; otherwise it
///   replaces the stored transaction with that id.
/// * `delete` does nothing when the id is unknown.
abstract interface class TransactionWriter {
  Future<int> save(TransactionEntity transaction);

  Future<void> delete(int id);
}

/// Full access, implemented by the data layer.
abstract interface class TransactionRepository
    implements TransactionReader, TransactionWriter {}
