import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/core/domain/year_month.dart';
import 'package:personal_finance_management/features/budgets/domain/entities/budget_entity.dart';
import 'package:personal_finance_management/features/categories/domain/entities/category_entity.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_entity.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_input.dart';

/// Small builders that keep tests focused on the values that matter.
const march2026 = YearMonth(year: 2026, month: 3);

final defaultTimestamp = DateTime(2026, 3, 15, 8);

CategoryEntity aCategory({
  int? id,
  String name = 'Groceries',
  TransactionType type = TransactionType.expense,
  bool isArchived = false,
}) => CategoryEntity(
  id: id,
  name: name,
  type: type,
  iconKey: 'cart',
  colorValue: 0xFF2E7D32,
  isArchived: isArchived,
);

TransactionEntity aTransaction({
  int? id,
  String title = 'Weekly shop',
  int amountMinor = 1000,
  TransactionType type = TransactionType.expense,
  int categoryId = 1,
  String? description,
  DateTime? transactionDate,
  DateTime? createdAt,
  DateTime? updatedAt,
}) => TransactionEntity(
  id: id,
  title: title,
  amount: Money(amountMinor),
  type: type,
  categoryId: categoryId,
  description: description,
  transactionDate: transactionDate ?? DateTime(2026, 3, 15),
  createdAt: createdAt ?? defaultTimestamp,
  updatedAt: updatedAt ?? defaultTimestamp,
);

TransactionInput anInput({
  int? id,
  String title = 'Weekly shop',
  int amountMinor = 1000,
  TransactionType type = TransactionType.expense,
  int categoryId = 1,
  String? description,
  DateTime? transactionDate,
}) => TransactionInput(
  id: id,
  title: title,
  amount: Money(amountMinor),
  type: type,
  categoryId: categoryId,
  description: description,
  transactionDate: transactionDate ?? DateTime(2026, 3, 15),
);

BudgetEntity aBudget({
  int categoryId = 1,
  YearMonth month = march2026,
  int limitMinor = 10000,
}) => BudgetEntity(
  categoryId: categoryId,
  month: month,
  monthlyLimit: Money(limitMinor),
);
