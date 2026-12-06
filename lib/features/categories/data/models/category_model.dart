import 'package:isar_community/isar.dart';

import '../../../../core/domain/transaction_type.dart';
import '../../domain/entities/category_entity.dart';

part 'category_model.g.dart';

/// How a category is stored in Isar. Only the data layer sees this class.
@collection
class CategoryModel {
  Id id = Isar.autoIncrement;

  late String name;

  @Enumerated(EnumType.name)
  late TransactionType type;

  late String iconKey;

  late int colorValue;

  @Index()
  late bool isArchived;

  late bool isDefault;

  CategoryEntity toEntity() => CategoryEntity(
    id: id,
    name: name,
    type: type,
    iconKey: iconKey,
    colorValue: colorValue,
    isArchived: isArchived,
    isDefault: isDefault,
  );
}

extension CategoryToModel on CategoryEntity {
  CategoryModel toModel() => CategoryModel()
    ..id = id ?? Isar.autoIncrement
    ..name = name
    ..type = type
    ..iconKey = iconKey
    ..colorValue = colorValue
    ..isArchived = isArchived
    ..isDefault = isDefault;
}
