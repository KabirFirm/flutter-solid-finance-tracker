// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_totals.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionTotals {

 Money get income; Money get expense;
/// Create a copy of TransactionTotals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionTotalsCopyWith<TransactionTotals> get copyWith => _$TransactionTotalsCopyWithImpl<TransactionTotals>(this as TransactionTotals, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TransactionTotals;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionTotals&&(identical(other.income, _this.income) || other.income == _this.income)&&(identical(other.expense, _this.expense) || other.expense == _this.expense));
}


@override
int get hashCode {
  final _this = this as TransactionTotals;
  return Object.hash(runtimeType,_this.income,_this.expense);
}

@override
String toString() {
  final _this = this as TransactionTotals;
  return 'TransactionTotals(income: ${_this.income}, expense: ${_this.expense})';
}


}

/// @nodoc
abstract mixin class $TransactionTotalsCopyWith<$Res>  {
  factory $TransactionTotalsCopyWith(TransactionTotals value, $Res Function(TransactionTotals) _then) = _$TransactionTotalsCopyWithImpl;
@useResult
$Res call({
 Money income, Money expense
});


$MoneyCopyWith<$Res> get income;$MoneyCopyWith<$Res> get expense;

}
/// @nodoc
class _$TransactionTotalsCopyWithImpl<$Res>
    implements $TransactionTotalsCopyWith<$Res> {
  _$TransactionTotalsCopyWithImpl(this._self, this._then);

  final TransactionTotals _self;
  final $Res Function(TransactionTotals) _then;

/// Create a copy of TransactionTotals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? income = null,Object? expense = null,}) {
  return _then(TransactionTotals(
income: null == income ? _self.income : income // ignore: cast_nullable_to_non_nullable
as Money,expense: null == expense ? _self.expense : expense // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}
/// Create a copy of TransactionTotals
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get income {
  
  return $MoneyCopyWith<$Res>(_self.income, (value) {
    return _then(_self.copyWith(income: value));
  });
}/// Create a copy of TransactionTotals
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get expense {
  
  return $MoneyCopyWith<$Res>(_self.expense, (value) {
    return _then(_self.copyWith(expense: value));
  });
}
}


/// Adds pattern-matching-related methods to [TransactionTotals].
extension TransactionTotalsPatterns on TransactionTotals {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionTotals value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionTotals() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionTotals value)  $default,){
final _that = this;
switch (_that) {
case _TransactionTotals():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionTotals value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionTotals() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Money income,  Money expense)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionTotals() when $default != null:
return $default(_that.income,_that.expense);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Money income,  Money expense)  $default,) {final _that = this;
switch (_that) {
case _TransactionTotals():
return $default(_that.income,_that.expense);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Money income,  Money expense)?  $default,) {final _that = this;
switch (_that) {
case _TransactionTotals() when $default != null:
return $default(_that.income,_that.expense);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionTotals extends TransactionTotals {
  const _TransactionTotals({this.income = Money.zero, this.expense = Money.zero}): super._();
  

@override@JsonKey() final  Money income;
@override@JsonKey() final  Money expense;

/// Create a copy of TransactionTotals
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionTotalsCopyWith<_TransactionTotals> get copyWith => __$TransactionTotalsCopyWithImpl<_TransactionTotals>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionTotals&&(identical(other.income, income) || other.income == income)&&(identical(other.expense, expense) || other.expense == expense));
}


@override
int get hashCode {
    return Object.hash(runtimeType,income,expense);
}

@override
String toString() {
    return 'TransactionTotals(income: $income, expense: $expense)';
}


}

/// @nodoc
abstract mixin class _$TransactionTotalsCopyWith<$Res> implements $TransactionTotalsCopyWith<$Res> {
  factory _$TransactionTotalsCopyWith(_TransactionTotals value, $Res Function(_TransactionTotals) _then) = __$TransactionTotalsCopyWithImpl;
@override @useResult
$Res call({
 Money income, Money expense
});


@override $MoneyCopyWith<$Res> get income;@override $MoneyCopyWith<$Res> get expense;

}
/// @nodoc
class __$TransactionTotalsCopyWithImpl<$Res>
    implements _$TransactionTotalsCopyWith<$Res> {
  __$TransactionTotalsCopyWithImpl(this._self, this._then);

  final _TransactionTotals _self;
  final $Res Function(_TransactionTotals) _then;

/// Create a copy of TransactionTotals
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? income = null,Object? expense = null,}) {
  return _then(_TransactionTotals(
income: null == income ? _self.income : income // ignore: cast_nullable_to_non_nullable
as Money,expense: null == expense ? _self.expense : expense // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}

/// Create a copy of TransactionTotals
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get income {
  
  return $MoneyCopyWith<$Res>(_self.income, (value) {
    return _then(_self.copyWith(income: value));
  });
}/// Create a copy of TransactionTotals
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get expense {
  
  return $MoneyCopyWith<$Res>(_self.expense, (value) {
    return _then(_self.copyWith(expense: value));
  });
}
}

// dart format on
