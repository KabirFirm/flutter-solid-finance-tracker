import '../entities/transaction_entity.dart';
import '../repositories/transaction_repository.dart';
import '../rules/transaction_rule.dart';

/// Checks every [TransactionRule] and then stores the transaction.
class SaveTransaction {
  SaveTransaction(this._writer, this._rules);

  final TransactionWriter _writer;
  final List<TransactionRule> _rules;

  /// Returns the id of the saved transaction.
  ///
  /// Throws a `ValidationException` from the first rule that fails; nothing
  /// is saved in that case.
  Future<int> call(TransactionEntity transaction) async {
    final normalized = _normalize(transaction);
    for (final rule in _rules) {
      await rule.enforce(normalized);
    }
    return _writer.save(normalized);
  }

  static TransactionEntity _normalize(TransactionEntity transaction) {
    final note = transaction.note?.trim();
    return transaction.copyWith(note: (note?.isEmpty ?? true) ? null : note);
  }
}
