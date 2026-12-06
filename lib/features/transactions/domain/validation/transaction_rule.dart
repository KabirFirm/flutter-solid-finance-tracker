import '../../../../core/domain/app_exception.dart';
import '../entities/transaction_entity.dart';

/// One business rule a transaction must satisfy before it is saved.
///
/// New rules are added by writing a class and registering it with the
/// `TransactionValidator`; neither the validator nor `SaveTransaction`
/// changes.
abstract interface class TransactionRule {
  /// Returns the problem, or null when [transaction] satisfies the rule.
  Future<ValidationIssue?> check(TransactionEntity transaction);
}
