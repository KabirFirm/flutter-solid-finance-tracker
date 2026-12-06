// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionListState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionListState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionListState()';
}


}

/// @nodoc
class $TransactionListStateCopyWith<$Res>  {
$TransactionListStateCopyWith(TransactionListState _, $Res Function(TransactionListState) __);
}


/// Adds pattern-matching-related methods to [TransactionListState].
extension TransactionListStatePatterns on TransactionListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TransactionListLoading value)?  loading,TResult Function( TransactionListLoaded value)?  loaded,TResult Function( TransactionListFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TransactionListLoading() when loading != null:
return loading(_that);case TransactionListLoaded() when loaded != null:
return loaded(_that);case TransactionListFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TransactionListLoading value)  loading,required TResult Function( TransactionListLoaded value)  loaded,required TResult Function( TransactionListFailure value)  failure,}){
final _that = this;
switch (_that) {
case TransactionListLoading():
return loading(_that);case TransactionListLoaded():
return loaded(_that);case TransactionListFailure():
return failure(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TransactionListLoading value)?  loading,TResult? Function( TransactionListLoaded value)?  loaded,TResult? Function( TransactionListFailure value)?  failure,}){
final _that = this;
switch (_that) {
case TransactionListLoading() when loading != null:
return loading(_that);case TransactionListLoaded() when loaded != null:
return loaded(_that);case TransactionListFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<TransactionDay> days,  TransactionTotals totals)?  loaded,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TransactionListLoading() when loading != null:
return loading();case TransactionListLoaded() when loaded != null:
return loaded(_that.days,_that.totals);case TransactionListFailure() when failure != null:
return failure(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<TransactionDay> days,  TransactionTotals totals)  loaded,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case TransactionListLoading():
return loading();case TransactionListLoaded():
return loaded(_that.days,_that.totals);case TransactionListFailure():
return failure(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<TransactionDay> days,  TransactionTotals totals)?  loaded,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case TransactionListLoading() when loading != null:
return loading();case TransactionListLoaded() when loaded != null:
return loaded(_that.days,_that.totals);case TransactionListFailure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class TransactionListLoading implements TransactionListState {
  const TransactionListLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionListLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionListState.loading()';
}


}




/// @nodoc


class TransactionListLoaded implements TransactionListState {
  const TransactionListLoaded({required  List<TransactionDay> days, required this.totals}): _days = days;
  

 final  List<TransactionDay> _days;
 List<TransactionDay> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

 final  TransactionTotals totals;

/// Create a copy of TransactionListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionListLoadedCopyWith<TransactionListLoaded> get copyWith => _$TransactionListLoadedCopyWithImpl<TransactionListLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionListLoaded&&const DeepCollectionEquality().equals(other.days, _days)&&(identical(other.totals, totals) || other.totals == totals));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_days),totals);
}

@override
String toString() {
    return 'TransactionListState.loaded(days: $days, totals: $totals)';
}


}

/// @nodoc
abstract mixin class $TransactionListLoadedCopyWith<$Res> implements $TransactionListStateCopyWith<$Res> {
  factory $TransactionListLoadedCopyWith(TransactionListLoaded value, $Res Function(TransactionListLoaded) _then) = _$TransactionListLoadedCopyWithImpl;
@useResult
$Res call({
 List<TransactionDay> days, TransactionTotals totals
});


$TransactionTotalsCopyWith<$Res> get totals;

}
/// @nodoc
class _$TransactionListLoadedCopyWithImpl<$Res>
    implements $TransactionListLoadedCopyWith<$Res> {
  _$TransactionListLoadedCopyWithImpl(this._self, this._then);

  final TransactionListLoaded _self;
  final $Res Function(TransactionListLoaded) _then;

/// Create a copy of TransactionListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? days = null,Object? totals = null,}) {
  return _then(TransactionListLoaded(
days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<TransactionDay>,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as TransactionTotals,
  ));
}

/// Create a copy of TransactionListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionTotalsCopyWith<$Res> get totals {
  
  return $TransactionTotalsCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}

/// @nodoc


class TransactionListFailure implements TransactionListState {
  const TransactionListFailure(this.message);
  

 final  String message;

/// Create a copy of TransactionListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionListFailureCopyWith<TransactionListFailure> get copyWith => _$TransactionListFailureCopyWithImpl<TransactionListFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionListFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'TransactionListState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class $TransactionListFailureCopyWith<$Res> implements $TransactionListStateCopyWith<$Res> {
  factory $TransactionListFailureCopyWith(TransactionListFailure value, $Res Function(TransactionListFailure) _then) = _$TransactionListFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$TransactionListFailureCopyWithImpl<$Res>
    implements $TransactionListFailureCopyWith<$Res> {
  _$TransactionListFailureCopyWithImpl(this._self, this._then);

  final TransactionListFailure _self;
  final $Res Function(TransactionListFailure) _then;

/// Create a copy of TransactionListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(TransactionListFailure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$TransactionDay {

 DateTime get day; List<TransactionListItem> get items;
/// Create a copy of TransactionDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionDayCopyWith<TransactionDay> get copyWith => _$TransactionDayCopyWithImpl<TransactionDay>(this as TransactionDay, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TransactionDay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionDay&&(identical(other.day, _this.day) || other.day == _this.day)&&const DeepCollectionEquality().equals(other.items, _this.items));
}


@override
int get hashCode {
  final _this = this as TransactionDay;
  return Object.hash(runtimeType,_this.day,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as TransactionDay;
  return 'TransactionDay(day: ${_this.day}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $TransactionDayCopyWith<$Res>  {
  factory $TransactionDayCopyWith(TransactionDay value, $Res Function(TransactionDay) _then) = _$TransactionDayCopyWithImpl;
@useResult
$Res call({
 DateTime day, List<TransactionListItem> items
});




}
/// @nodoc
class _$TransactionDayCopyWithImpl<$Res>
    implements $TransactionDayCopyWith<$Res> {
  _$TransactionDayCopyWithImpl(this._self, this._then);

  final TransactionDay _self;
  final $Res Function(TransactionDay) _then;

/// Create a copy of TransactionDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? items = null,}) {
  return _then(TransactionDay(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<TransactionListItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionDay].
extension TransactionDayPatterns on TransactionDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionDay value)  $default,){
final _that = this;
switch (_that) {
case _TransactionDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionDay value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime day,  List<TransactionListItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionDay() when $default != null:
return $default(_that.day,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime day,  List<TransactionListItem> items)  $default,) {final _that = this;
switch (_that) {
case _TransactionDay():
return $default(_that.day,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime day,  List<TransactionListItem> items)?  $default,) {final _that = this;
switch (_that) {
case _TransactionDay() when $default != null:
return $default(_that.day,_that.items);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionDay implements TransactionDay {
  const _TransactionDay({required this.day, required  List<TransactionListItem> items}): _items = items;
  

@override final  DateTime day;
 final  List<TransactionListItem> _items;
@override List<TransactionListItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of TransactionDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionDayCopyWith<_TransactionDay> get copyWith => __$TransactionDayCopyWithImpl<_TransactionDay>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionDay&&(identical(other.day, day) || other.day == day)&&const DeepCollectionEquality().equals(other.items, _items));
}


@override
int get hashCode {
    return Object.hash(runtimeType,day,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'TransactionDay(day: $day, items: $items)';
}


}

/// @nodoc
abstract mixin class _$TransactionDayCopyWith<$Res> implements $TransactionDayCopyWith<$Res> {
  factory _$TransactionDayCopyWith(_TransactionDay value, $Res Function(_TransactionDay) _then) = __$TransactionDayCopyWithImpl;
@override @useResult
$Res call({
 DateTime day, List<TransactionListItem> items
});




}
/// @nodoc
class __$TransactionDayCopyWithImpl<$Res>
    implements _$TransactionDayCopyWith<$Res> {
  __$TransactionDayCopyWithImpl(this._self, this._then);

  final _TransactionDay _self;
  final $Res Function(_TransactionDay) _then;

/// Create a copy of TransactionDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? items = null,}) {
  return _then(_TransactionDay(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<TransactionListItem>,
  ));
}


}

/// @nodoc
mixin _$TransactionListItem {

 TransactionEntity get transaction; CategoryEntity? get category;
/// Create a copy of TransactionListItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionListItemCopyWith<TransactionListItem> get copyWith => _$TransactionListItemCopyWithImpl<TransactionListItem>(this as TransactionListItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TransactionListItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionListItem&&(identical(other.transaction, _this.transaction) || other.transaction == _this.transaction)&&(identical(other.category, _this.category) || other.category == _this.category));
}


@override
int get hashCode {
  final _this = this as TransactionListItem;
  return Object.hash(runtimeType,_this.transaction,_this.category);
}

@override
String toString() {
  final _this = this as TransactionListItem;
  return 'TransactionListItem(transaction: ${_this.transaction}, category: ${_this.category})';
}


}

/// @nodoc
abstract mixin class $TransactionListItemCopyWith<$Res>  {
  factory $TransactionListItemCopyWith(TransactionListItem value, $Res Function(TransactionListItem) _then) = _$TransactionListItemCopyWithImpl;
@useResult
$Res call({
 TransactionEntity transaction, CategoryEntity? category
});


$TransactionEntityCopyWith<$Res> get transaction;$CategoryEntityCopyWith<$Res>? get category;

}
/// @nodoc
class _$TransactionListItemCopyWithImpl<$Res>
    implements $TransactionListItemCopyWith<$Res> {
  _$TransactionListItemCopyWithImpl(this._self, this._then);

  final TransactionListItem _self;
  final $Res Function(TransactionListItem) _then;

/// Create a copy of TransactionListItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transaction = null,Object? category = freezed,}) {
  return _then(TransactionListItem(
transaction: null == transaction ? _self.transaction : transaction // ignore: cast_nullable_to_non_nullable
as TransactionEntity,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryEntity?,
  ));
}
/// Create a copy of TransactionListItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionEntityCopyWith<$Res> get transaction {
  
  return $TransactionEntityCopyWith<$Res>(_self.transaction, (value) {
    return _then(_self.copyWith(transaction: value));
  });
}/// Create a copy of TransactionListItem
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


/// Adds pattern-matching-related methods to [TransactionListItem].
extension TransactionListItemPatterns on TransactionListItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionListItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionListItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionListItem value)  $default,){
final _that = this;
switch (_that) {
case _TransactionListItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionListItem value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionListItem() when $default != null:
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
case _TransactionListItem() when $default != null:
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
case _TransactionListItem():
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
case _TransactionListItem() when $default != null:
return $default(_that.transaction,_that.category);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionListItem implements TransactionListItem {
  const _TransactionListItem({required this.transaction, required this.category});
  

@override final  TransactionEntity transaction;
@override final  CategoryEntity? category;

/// Create a copy of TransactionListItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionListItemCopyWith<_TransactionListItem> get copyWith => __$TransactionListItemCopyWithImpl<_TransactionListItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionListItem&&(identical(other.transaction, transaction) || other.transaction == transaction)&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode {
    return Object.hash(runtimeType,transaction,category);
}

@override
String toString() {
    return 'TransactionListItem(transaction: $transaction, category: $category)';
}


}

/// @nodoc
abstract mixin class _$TransactionListItemCopyWith<$Res> implements $TransactionListItemCopyWith<$Res> {
  factory _$TransactionListItemCopyWith(_TransactionListItem value, $Res Function(_TransactionListItem) _then) = __$TransactionListItemCopyWithImpl;
@override @useResult
$Res call({
 TransactionEntity transaction, CategoryEntity? category
});


@override $TransactionEntityCopyWith<$Res> get transaction;@override $CategoryEntityCopyWith<$Res>? get category;

}
/// @nodoc
class __$TransactionListItemCopyWithImpl<$Res>
    implements _$TransactionListItemCopyWith<$Res> {
  __$TransactionListItemCopyWithImpl(this._self, this._then);

  final _TransactionListItem _self;
  final $Res Function(_TransactionListItem) _then;

/// Create a copy of TransactionListItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transaction = null,Object? category = freezed,}) {
  return _then(_TransactionListItem(
transaction: null == transaction ? _self.transaction : transaction // ignore: cast_nullable_to_non_nullable
as TransactionEntity,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CategoryEntity?,
  ));
}

/// Create a copy of TransactionListItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionEntityCopyWith<$Res> get transaction {
  
  return $TransactionEntityCopyWith<$Res>(_self.transaction, (value) {
    return _then(_self.copyWith(transaction: value));
  });
}/// Create a copy of TransactionListItem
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
