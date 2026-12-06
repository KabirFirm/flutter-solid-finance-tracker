import 'package:isar_community/isar.dart';

import '../../../../core/domain/transaction_type.dart';

part 'transaction_model.g.dart';

/// How a transaction is stored in Isar. Schema only; conversion lives in
/// `transaction_mapper.dart`.
///
/// [categoryId] is a plain foreign key rather than an `IsarLink`: links load
/// lazily and are awkward to map and fake. `DeleteCategory` keeps the
/// reference valid instead.
@collection
class TransactionModel {
  Id id = Isar.autoIncrement;

  late String title;

  late int amountMinor;

  /// Stored by name, so reordering the enum never corrupts data.
  @Enumerated(EnumType.name)
  late TransactionType type;

  @Index()
  late int categoryId;

  String? description;

  @Index()
  late DateTime transactionDate;

  late DateTime createdAt;

  late DateTime updatedAt;
}
