// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'categorized_transaction.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CategorizedTransaction {

 TransactionEntity get transaction; CategoryEntity? get category;
/// Create a copy of CategorizedTransaction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CategorizedTransactionCopyWith<CategorizedTransaction> get copyWith => _$CategorizedTransactionCopyWithImpl<CategorizedTransaction>(this as CategorizedTransaction, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CategorizedTransaction;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CategorizedTransaction&&(identical(other.transaction, _this.transaction) || other.transaction == _this.transaction)&&(identical(other.category, _this.category) || other.category == _this.category));
}


@override
int get hashCode {
  final _this = this as CategorizedTransaction;
  return Object.hash(runtimeType,_this.transaction,_this.category);
}

@override
String toString() {
  final _this = this as CategorizedTransaction;
  return 'CategorizedTransaction(transaction: ${_this.transaction}, category: ${_this.category})';
}


}

/// @nodoc
abstract mixin class $CategorizedTransactionCopyWith<$Res>  {
  factory $CategorizedTransactionCopyWith(CategorizedTransaction value, $Res Function(CategorizedTransaction) _then) = _$CategorizedTransactionCopyWithImpl;
@useResult
$Res call({
 TransactionEntity transaction, CategoryEntity? category
});


$TransactionEntityCopyWith<$Res> get transaction;$CategoryEntityCopyWith<$Res>? get category;

}
/// @nodoc
class _$CategorizedTransactionCopyWithImpl<$Res>
    implements $CategorizedTransactionCopyWith<$Res> {
  _$CategorizedTransactionCopyWithImpl(this._self, this._then);

  final CategorizedTransaction _self;
  final $Res Function(CategorizedTransaction) _then;

/// Create a copy of CategorizedTransaction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transaction = null,Object? category = freezed,}) {
  return _then(CategorizedTransaction(
transaction: null == transaction ? _self.transaction : transaction // ignore: cast_nullable_to_non_nullable
as TransactionEntity,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryEntity?,
  ));
}
/// Create a copy of CategorizedTransaction
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionEntityCopyWith<$Res> get transaction {
  
  return $TransactionEntityCopyWith<$Res>(_self.transaction, (value) {
    return _then(_self.copyWith(transaction: value));
  });
}/// Create a copy of CategorizedTransaction
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryEntityCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategoryEntityCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// Adds pattern-matching-related methods to [CategorizedTransaction].
extension CategorizedTransactionPatterns on CategorizedTransaction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CategorizedTransaction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CategorizedTransaction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CategorizedTransaction value)  $default,){
final _that = this;
switch (_that) {
case _CategorizedTransaction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CategorizedTransaction value)?  $default,){
final _that = this;
switch (_that) {
case _CategorizedTransaction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TransactionEntity transaction,  CategoryEntity? category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CategorizedTransaction() when $default != null:
return $default(_that.transaction,_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TransactionEntity transaction,  CategoryEntity? category)  $default,) {final _that = this;
switch (_that) {
case _CategorizedTransaction():
return $default(_that.transaction,_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TransactionEntity transaction,  CategoryEntity? category)?  $default,) {final _that = this;
switch (_that) {
case _CategorizedTransaction() when $default != null:
return $default(_that.transaction,_that.category);case _:
  return null;

}
}

}

/// @nodoc


class _CategorizedTransaction implements CategorizedTransaction {
  const _CategorizedTransaction({required this.transaction, required this.category});
  

@override final  TransactionEntity transaction;
@override final  CategoryEntity? category;

/// Create a copy of CategorizedTransaction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CategorizedTransactionCopyWith<_CategorizedTransaction> get copyWith => __$CategorizedTransactionCopyWithImpl<_CategorizedTransaction>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CategorizedTransaction&&(identical(other.transaction, transaction) || other.transaction == transaction)&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode {
    return Object.hash(runtimeType,transaction,category);
}

@override
String toString() {
    return 'CategorizedTransaction(transaction: $transaction, category: $category)';
}


}

/// @nodoc
abstract mixin class _$CategorizedTransactionCopyWith<$Res> implements $CategorizedTransactionCopyWith<$Res> {
  factory _$CategorizedTransactionCopyWith(_CategorizedTransaction value, $Res Function(_CategorizedTransaction) _then) = __$CategorizedTransactionCopyWithImpl;
@override @useResult
$Res call({
 TransactionEntity transaction, CategoryEntity? category
});


@override $TransactionEntityCopyWith<$Res> get transaction;@override $CategoryEntityCopyWith<$Res>? get category;

}
/// @nodoc
class __$CategorizedTransactionCopyWithImpl<$Res>
    implements _$CategorizedTransactionCopyWith<$Res> {
  __$CategorizedTransactionCopyWithImpl(this._self, this._then);

  final _CategorizedTransaction _self;
  final $Res Function(_CategorizedTransaction) _then;

/// Create a copy of CategorizedTransaction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transaction = null,Object? category = freezed,}) {
  return _then(_CategorizedTransaction(
transaction: null == transaction ? _self.transaction : transaction // ignore: cast_nullable_to_non_nullable
as TransactionEntity,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryEntity?,
  ));
}

/// Create a copy of CategorizedTransaction
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionEntityCopyWith<$Res> get transaction {
  
  return $TransactionEntityCopyWith<$Res>(_self.transaction, (value) {
    return _then(_self.copyWith(transaction: value));
  });
}/// Create a copy of CategorizedTransaction
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategoryEntityCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $CategoryEntityCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}

// dart format on
