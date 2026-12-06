import 'package:personal_finance_management/core/domain/money.dart';
import 'package:personal_finance_management/core/domain/transaction_type.dart';
import 'package:personal_finance_management/features/categories/domain/entities/category.dart';
import 'package:personal_finance_management/features/transactions/domain/entities/transaction_entity.dart';

/// Small builders that keep tests focused on the values that matter.
Category aCategory({
  int? id,
  String name = 'Groceries',
  TransactionType type = TransactionType.expense,
  bool isArchived = false,
}) => Category(
  id: id,
  name: name,
  type: type,
  iconKey: 'cart',
  colorValue: 0xFF2E7D32,
  isArchived: isArchived,
);

TransactionEntity aTransaction({
  int? id,
  int amountMinor = 1000,
  TransactionType type = TransactionType.expense,
  int categoryId = 1,
  DateTime? date,
  String? note,
}) => TransactionEntity(
  id: id,
  amount: Money(amountMinor),
  type: type,
  categoryId: categoryId,
  date: date ?? DateTime(2026, 3, 15),
  note: note,
);
