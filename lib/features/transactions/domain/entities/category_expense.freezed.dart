// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_expense.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CategoryExpense {

 CategoryEntity get category; Money get amount;/// Between 0 and 1.
 double get share;
/// Create a copy of CategoryExpense
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategoryExpenseCopyWith<CategoryExpense> get copyWith => _$CategoryExpenseCopyWithImpl<CategoryExpense>(this as CategoryExpense, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CategoryExpense;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategoryExpense&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.share, _this.share) || other.share == _this.share));
}


@override
int get hashCode {
  final _this = this as CategoryExpense;
  return Object.hash(runtimeType,_this.category,_this.amount,_this.share);
}

@override
String toString() {
  final _this = this as CategoryExpense;
  return 'CategoryExpense(category: ${_this.category}, amount: ${_this.amount}, share: ${_this.share})';
}


}

/// @nodoc
abstract mixin class $CategoryExpenseCopyWith<$Res>  {
  factory $CategoryExpenseCopyWith(CategoryExpense value, $Res Function(CategoryExpense) _then) = _$CategoryExpenseCopyWithImpl;
@useResult
$Res call({
 CategoryEntity category, Money amount, double share
});


$CategoryEntityCopyWith<$Res> get category;$MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class _$CategoryExpenseCopyWithImpl<$Res>
    implements $CategoryExpenseCopyWith<$Res> {
  _$CategoryExpenseCopyWithImpl(this._self, this._then);

  final CategoryExpense _self;
  final $Res Function(CategoryExpense) _then;

/// Create a copy of CategoryExpense
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? category = null,Object? amount = null,Object? share = null,}) {
  return _then(CategoryExpense(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryEntity,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,share: null == share ? _self.share : share // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of CategoryExpense
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryEntityCopyWith<$Res> get category {
  
  return $CategoryEntityCopyWith<$Res>(_self.category, (value) {
    return _then(_self.copyWith(category: value));
  });
}/// Create a copy of CategoryExpense
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get amount {
  
  return $MoneyCopyWith<$Res>(_self.amount, (value) {
    return _then(_self.copyWith(amount: value));
  });
}
}


/// Adds pattern-matching-related methods to [CategoryExpense].
extension CategoryExpensePatterns on CategoryExpense {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategoryExpense value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategoryExpense() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategoryExpense value)  $default,){
final _that = this;
switch (_that) {
case _CategoryExpense():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategoryExpense value)?  $default,){
final _that = this;
switch (_that) {
case _CategoryExpense() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CategoryEntity category,  Money amount,  double share)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategoryExpense() when $default != null:
return $default(_that.category,_that.amount,_that.share);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CategoryEntity category,  Money amount,  double share)  $default,) {final _that = this;
switch (_that) {
case _CategoryExpense():
return $default(_that.category,_that.amount,_that.share);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CategoryEntity category,  Money amount,  double share)?  $default,) {final _that = this;
switch (_that) {
case _CategoryExpense() when $default != null:
return $default(_that.category,_that.amount,_that.share);case _:
  return null;

}
}

}

/// @nodoc


class _CategoryExpense implements CategoryExpense {
  const _CategoryExpense({required this.category, required this.amount, required this.share});
  

@override final  CategoryEntity category;
@override final  Money amount;
/// Between 0 and 1.
@override final  double share;

/// Create a copy of CategoryExpense
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategoryExpenseCopyWith<_CategoryExpense> get copyWith => __$CategoryExpenseCopyWithImpl<_CategoryExpense>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategoryExpense&&(identical(other.category, category) || other.category == category)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.share, share) || other.share == share));
}


@override
int get hashCode {
    return Object.hash(runtimeType,category,amount,share);
}

@override
String toString() {
    return 'CategoryExpense(category: $category, amount: $amount, share: $share)';
}


}

/// @nodoc
abstract mixin class _$CategoryExpenseCopyWith<$Res> implements $CategoryExpenseCopyWith<$Res> {
  factory _$CategoryExpenseCopyWith(_CategoryExpense value, $Res Function(_CategoryExpense) _then) = __$CategoryExpenseCopyWithImpl;
@override @useResult
$Res call({
 CategoryEntity category, Money amount, double share
});


@override $CategoryEntityCopyWith<$Res> get category;@override $MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class __$CategoryExpenseCopyWithImpl<$Res>
    implements _$CategoryExpenseCopyWith<$Res> {
  __$CategoryExpenseCopyWithImpl(this._self, this._then);

  final _CategoryExpense _self;
  final $Res Function(_CategoryExpense) _then;

/// Create a copy of CategoryExpense
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? category = null,Object? amount = null,Object? share = null,}) {
  return _then(_CategoryExpense(
category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryEntity,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,share: null == share ? _self.share : share // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of CategoryExpense
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryEntityCopyWith<$Res> get category {
  
  return $CategoryEntityCopyWith<$Res>(_self.category, (value) {
    return _then(_self.copyWith(category: value));
  });
}/// Create a copy of CategoryExpense
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get amount {
  
  return $MoneyCopyWith<$Res>(_self.amount, (value) {
    return _then(_self.copyWith(amount: value));
  });
}
}

// dart format on
