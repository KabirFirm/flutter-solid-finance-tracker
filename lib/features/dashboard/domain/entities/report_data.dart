import '../../../../core/domain/year_month.dart';
import '../../../budgets/domain/entities/budget_entity.dart';
import '../../../categories/domain/entities/category_entity.dart';
import '../../../transactions/domain/entities/transaction_entity.dart';

/// Everything known about one month, handed to each [ReportMetric].
///
/// Built once per change so every metric works from the same snapshot.
class ReportData {
  ReportData({
    required this.month,
    required this.transactions,
    required this.categoriesById,
    required this.budgets,
  });

  final YearMonth month;
  final List<TransactionEntity> transactions;

  /// Includes archived categories, which still label older transactions.
  final Map<int, CategoryEntity> categoriesById;
  final List<BudgetEntity> budgets;
}
