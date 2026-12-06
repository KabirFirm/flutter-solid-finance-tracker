import 'package:isar_community/isar.dart';

import '../../domain/entities/category_entity.dart';
import '../models/category_model.dart';

/// Converts between the stored [CategoryModel] and the domain entity.
extension CategoryModelMapper on CategoryModel {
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

extension CategoryEntityMapper on CategoryEntity {
  /// A new entity (null id) gets [Isar.autoIncrement], so Isar assigns one.
  CategoryModel toModel() => CategoryModel()
    ..id = id ?? Isar.autoIncrement
    ..name = name
    ..type = type
    ..iconKey = iconKey
    ..colorValue = colorValue
    ..isArchived = isArchived
    ..isDefault = isDefault;
}
