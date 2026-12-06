import '../../../../core/domain/app_exception.dart';
import '../../../../core/domain/clock.dart';
import '../entities/transaction_entity.dart';
import 'transaction_rule.dart';

/// Transactions record what already happened, so they cannot be dated after
/// today. Any time on today's date is allowed.
class NotInFutureRule implements TransactionRule {
  const NotInFutureRule(this._clock);

  final Clock _clock;

  @override
  Future<void> enforce(TransactionEntity transaction) async {
    final now = _clock.now();
    final startOfTomorrow = DateTime(now.year, now.month, now.day + 1);
    if (!transaction.date.isBefore(startOfTomorrow)) {
      throw const ValidationException('Date cannot be in the future.');
    }
  }
}
