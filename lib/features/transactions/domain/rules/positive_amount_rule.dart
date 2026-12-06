import '../../../../core/domain/app_exception.dart';
import '../entities/transaction_entity.dart';
import 'transaction_rule.dart';

class PositiveAmountRule implements TransactionRule {
  const PositiveAmountRule();

  @override
  Future<void> enforce(TransactionEntity transaction) async {
    if (!transaction.amount.isPositive) {
      throw const ValidationException('Amount must be greater than zero.');
    }
  }
}
