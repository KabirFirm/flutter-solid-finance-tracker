import '../../../../core/domain/app_exception.dart';
import '../entities/transaction_entity.dart';
import 'transaction_rule.dart';

/// Runs every [TransactionRule] and reports all problems together, so the
/// user can fix every field in one go.
class TransactionValidator {
  const TransactionValidator(this._rules);

  final List<TransactionRule> _rules;

  /// Throws a [ValidationException] listing every broken rule.
  Future<void> validate(TransactionEntity transaction) async {
    final issues = <ValidationIssue>[];
    for (final rule in _rules) {
      final issue = await rule.check(transaction);
      if (issue != null) issues.add(issue);
    }
    if (issues.isNotEmpty) throw ValidationException(issues);
  }
}
