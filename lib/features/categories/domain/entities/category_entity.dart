import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/transaction_type.dart';

part 'category_entity.freezed.dart';

/// A label for transactions, such as "Groceries" or "Salary".
///
/// [iconKey] and [colorValue] are plain values so the domain stays free of
/// Flutter; the presentation layer maps them to `IconData` and `Color`.
@freezed
abstract class CategoryEntity with _$CategoryEntity {
  const CategoryEntity._();

  const factory CategoryEntity({
    int? id,
    required String name,
    required TransactionType type,
    required String iconKey,
    required int colorValue,
    @Default(false) bool isArchived,
    @Default(false) bool isDefault,
  }) = _CategoryEntity;

  bool get isNew => id == null;
}
