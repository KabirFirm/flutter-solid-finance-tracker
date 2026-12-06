import '../entities/transaction_entity.dart';
import '../entities/transaction_filter.dart';

/// Read access to transactions.
///
/// Reports, budgets and validation only read, so they depend on this narrow
/// interface rather than on [TransactionRepository].
///
/// Contract shared by every implementation (checked by
/// `test/contracts/transaction_repository_contract.dart`):
/// * `watch` returns exactly the transactions that
///   [TransactionFilter.matches] accepts: dated from `range.start`
///   (inclusive) to `range.end` (exclusive), and of the filter's type and
///   category when those are set. No match gives an empty list.
/// * Results are newest `transactionDate` first; equal dates are ordered by
///   id, highest first.
/// * `watch` emits the current result as soon as it is listened to, then
///   again after every change.
/// * `getById` returns null for an unknown id.
/// * A storage failure is reported as a `StorageException` (a stream emits
///   it as an error); no database-specific error type leaks out. Checked
///   for Isar by `test/data/storage_error_handling_test.dart`.
abstract interface class TransactionReader {
  Stream<List<TransactionEntity>> watch(TransactionFilter filter);

  Future<TransactionEntity?> getById(int id);
}

/// Write access to transactions.
///
/// * `save` inserts when the id is null and returns the new id; otherwise it
///   replaces the stored transaction with that id. All fields are stored as
///   given, timestamps included.
/// * `delete` does nothing when the id is unknown.
abstract interface class TransactionWriter {
  Future<int> save(TransactionEntity transaction);

  Future<void> delete(int id);
}

/// Full access, implemented by the data layer.
abstract interface class TransactionRepository
    implements TransactionReader, TransactionWriter {}
