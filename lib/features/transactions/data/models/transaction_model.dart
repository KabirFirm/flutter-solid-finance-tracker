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

  late int amountMinor;

  @Enumerated(EnumType.name)
  late TransactionType type;

  @Index()
  late int categoryId;

  @Index()
  late DateTime date;

  String? note;

  TransactionEntity toEntity() => TransactionEntity(
    id: id,
    amount: Money(amountMinor),
    type: type,
    categoryId: categoryId,
    date: date,
    note: note,
  );
}

extension TransactionToModel on TransactionEntity {
  TransactionModel toModel() => TransactionModel()
    ..id = id ?? Isar.autoIncrement
    ..amountMinor = amount.minorUnits
    ..type = type
    ..categoryId = categoryId
    ..date = date
    ..note = note;
}
