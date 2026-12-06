import '../entities/transaction_entity.dart';

/// One business rule a transaction must satisfy before it is saved.
///
/// New rules are added by writing a new class and registering it; the
/// `SaveTransaction` use case never changes.
abstract interface class TransactionRule {
  /// Throws a `ValidationException` when [transaction] breaks the rule.
  Future<void> enforce(TransactionEntity transaction);
}
