import 'package:isar_community/isar.dart';

import '../../../../core/domain/money.dart';
import '../../domain/entities/transaction_entity.dart';
import '../models/transaction_model.dart';

/// Converts between the stored [TransactionModel] and the domain entity.
extension TransactionModelMapper on TransactionModel {
  TransactionEntity toEntity() => TransactionEntity(
    id: id,
    title: title,
    amount: Money(amountMinor),
    type: type,
    categoryId: categoryId,
    description: description,
    transactionDate: transactionDate,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}

extension TransactionEntityMapper on TransactionEntity {
  /// A new entity (null id) gets [Isar.autoIncrement], so Isar assigns one.
  TransactionModel toModel() => TransactionModel()
    ..id = id ?? Isar.autoIncrement
    ..title = title
    ..amountMinor = amount.minorUnits
    ..type = type
    ..categoryId = categoryId
    ..description = description
    ..transactionDate = transactionDate
    ..createdAt = createdAt
    ..updatedAt = updatedAt;
}
