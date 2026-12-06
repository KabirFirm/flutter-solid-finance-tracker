import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/transaction_type.dart';

part 'category.freezed.dart';

/// A label for transactions, such as "Groceries" or "Salary".
///
/// [iconKey] and [colorValue] are plain values so the domain stays free of
/// Flutter; the presentation layer maps them to `IconData` and `Color`.
@freezed
abstract class Category with _$Category {
  const Category._();

  const factory Category({
    int? id,
    required String name,
    required TransactionType type,
    required String iconKey,
    required int colorValue,
    @Default(false) bool isArchived,
    @Default(false) bool isDefault,
  }) = _Category;

  bool get isNew => id == null;
}
