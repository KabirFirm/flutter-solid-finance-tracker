import 'package:isar_community/isar.dart';

import '../../../../core/domain/money.dart';
import '../../../../core/domain/transaction_type.dart';
import '../../domain/entities/transaction_entity.dart';

part 'transaction_model.g.dart';

/// How a transaction is stored in Isar.
///
/// [categoryId] is a plain foreign key rather than an `IsarLink`: links load
/// lazily and are awkward to map and fake. `DeleteCategory` keeps the
/// reference valid instead.
@collection
class TransactionModel {
  Id id = Isar.autoIncrement;

  late String title;

  late int amountMinor;

  @Enumerated(EnumType.name)
  late TransactionType type;

  @Index()
  late int categoryId;

  String? description;

  @Index()
  late DateTime transactionDate;

  late DateTime createdAt;

  late DateTime updatedAt;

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

extension TransactionToModel on TransactionEntity {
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
