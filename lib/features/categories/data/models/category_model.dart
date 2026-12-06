import 'package:isar_community/isar.dart';

import '../../../../core/domain/transaction_type.dart';

part 'category_model.g.dart';

/// How a category is stored in Isar. Schema only; conversion lives in
/// `category_mapper.dart`.
@collection
class CategoryModel {
  Id id = Isar.autoIncrement;

  late String name;

  /// Stored by name, so reordering the enum never corrupts data.
  @Enumerated(EnumType.name)
  late TransactionType type;

  late String iconKey;

  late int colorValue;

  @Index()
  late bool isArchived;

  late bool isDefault;
}
