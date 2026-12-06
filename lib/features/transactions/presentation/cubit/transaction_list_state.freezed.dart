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

/// Null shows both income and expenses.
 TransactionType? get type;/// Null shows every category.
 int? get categoryId;/// All categories, archived included, for labels and filter choices.
 List<CategoryEntity> get categories; TransactionListView get view;
/// Create a copy of TransactionListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionListStateCopyWith<TransactionListState> get copyWith => _$TransactionListStateCopyWithImpl<TransactionListState>(this as TransactionListState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TransactionListState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionListState&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&(identical(other.view, _this.view) || other.view == _this.view));
}


@override
int get hashCode {
  final _this = this as TransactionListState;
  return Object.hash(runtimeType,_this.type,_this.categoryId,const DeepCollectionEquality().hash(_this.categories),_this.view);
}

@override
String toString() {
  final _this = this as TransactionListState;
  return 'TransactionListState(type: ${_this.type}, categoryId: ${_this.categoryId}, categories: ${_this.categories}, view: ${_this.view})';
}


}

/// @nodoc
abstract mixin class $TransactionListStateCopyWith<$Res>  {
  factory $TransactionListStateCopyWith(TransactionListState value, $Res Function(TransactionListState) _then) = _$TransactionListStateCopyWithImpl;
@useResult
$Res call({
 TransactionType? type, int? categoryId, List<CategoryEntity> categories, TransactionListView view
});


$TransactionListViewCopyWith<$Res> get view;

}
/// @nodoc
class _$TransactionListStateCopyWithImpl<$Res>
    implements $TransactionListStateCopyWith<$Res> {
  _$TransactionListStateCopyWithImpl(this._self, this._then);

  final TransactionListState _self;
  final $Res Function(TransactionListState) _then;

/// Create a copy of TransactionListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = freezed,Object? categoryId = freezed,Object? categories = null,Object? view = null,}) {
  return _then(TransactionListState(
type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryEntity>,view: null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as TransactionListView,
  ));
}
/// Create a copy of TransactionListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionListViewCopyWith<$Res> get view {
  
  return $TransactionListViewCopyWith<$Res>(_self.view, (value) {
    return _then(_self.copyWith(view: value));
  });
}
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionListState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionListState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionListState value)  $default,){
final _that = this;
switch (_that) {
case _TransactionListState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionListState value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionListState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TransactionType? type,  int? categoryId,  List<CategoryEntity> categories,  TransactionListView view)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionListState() when $default != null:
return $default(_that.type,_that.categoryId,_that.categories,_that.view);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TransactionType? type,  int? categoryId,  List<CategoryEntity> categories,  TransactionListView view)  $default,) {final _that = this;
switch (_that) {
case _TransactionListState():
return $default(_that.type,_that.categoryId,_that.categories,_that.view);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TransactionType? type,  int? categoryId,  List<CategoryEntity> categories,  TransactionListView view)?  $default,) {final _that = this;
switch (_that) {
case _TransactionListState() when $default != null:
return $default(_that.type,_that.categoryId,_that.categories,_that.view);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionListState extends TransactionListState {
  const _TransactionListState({this.type, this.categoryId,  List<CategoryEntity> categories = const [], this.view = const TransactionListView.loading()}): _categories = categories,super._();
  

/// Null shows both income and expenses.
@override final  TransactionType? type;
/// Null shows every category.
@override final  int? categoryId;
/// All categories, archived included, for labels and filter choices.
 final  List<CategoryEntity> _categories;
/// All categories, archived included, for labels and filter choices.
@override@JsonKey() List<CategoryEntity> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override@JsonKey() final  TransactionListView view;

/// Create a copy of TransactionListState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionListStateCopyWith<_TransactionListState> get copyWith => __$TransactionListStateCopyWithImpl<_TransactionListState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionListState&&(identical(other.type, type) || other.type == type)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&const DeepCollectionEquality().equals(other.categories, _categories)&&(identical(other.view, view) || other.view == view));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,categoryId,const DeepCollectionEquality().hash(_categories),view);
}

@override
String toString() {
    return 'TransactionListState(type: $type, categoryId: $categoryId, categories: $categories, view: $view)';
}


}

/// @nodoc
abstract mixin class _$TransactionListStateCopyWith<$Res> implements $TransactionListStateCopyWith<$Res> {
  factory _$TransactionListStateCopyWith(_TransactionListState value, $Res Function(_TransactionListState) _then) = __$TransactionListStateCopyWithImpl;
@override @useResult
$Res call({
 TransactionType? type, int? categoryId, List<CategoryEntity> categories, TransactionListView view
});


@override $TransactionListViewCopyWith<$Res> get view;

}
/// @nodoc
class __$TransactionListStateCopyWithImpl<$Res>
    implements _$TransactionListStateCopyWith<$Res> {
  __$TransactionListStateCopyWithImpl(this._self, this._then);

  final _TransactionListState _self;
  final $Res Function(_TransactionListState) _then;

/// Create a copy of TransactionListState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = freezed,Object? categoryId = freezed,Object? categories = null,Object? view = null,}) {
  return _then(_TransactionListState(
type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryEntity>,view: null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as TransactionListView,
  ));
}

/// Create a copy of TransactionListState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionListViewCopyWith<$Res> get view {
  
  return $TransactionListViewCopyWith<$Res>(_self.view, (value) {
    return _then(_self.copyWith(view: value));
  });
}
}

/// @nodoc
mixin _$TransactionListView {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionListView);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionListView()';
}


}

/// @nodoc
class $TransactionListViewCopyWith<$Res>  {
$TransactionListViewCopyWith(TransactionListView _, $Res Function(TransactionListView) __);
}


/// Adds pattern-matching-related methods to [TransactionListView].
extension TransactionListViewPatterns on TransactionListView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TransactionListLoading value)?  loading,TResult Function( TransactionListEmpty value)?  empty,TResult Function( TransactionListLoaded value)?  loaded,TResult Function( TransactionListFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TransactionListLoading() when loading != null:
return loading(_that);case TransactionListEmpty() when empty != null:
return empty(_that);case TransactionListLoaded() when loaded != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TransactionListLoading value)  loading,required TResult Function( TransactionListEmpty value)  empty,required TResult Function( TransactionListLoaded value)  loaded,required TResult Function( TransactionListFailure value)  failure,}){
final _that = this;
switch (_that) {
case TransactionListLoading():
return loading(_that);case TransactionListEmpty():
return empty(_that);case TransactionListLoaded():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TransactionListLoading value)?  loading,TResult? Function( TransactionListEmpty value)?  empty,TResult? Function( TransactionListLoaded value)?  loaded,TResult? Function( TransactionListFailure value)?  failure,}){
final _that = this;
switch (_that) {
case TransactionListLoading() when loading != null:
return loading(_that);case TransactionListEmpty() when empty != null:
return empty(_that);case TransactionListLoaded() when loaded != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( bool filtered)?  empty,TResult Function( List<TransactionDay> days,  TransactionTotals totals)?  loaded,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TransactionListLoading() when loading != null:
return loading();case TransactionListEmpty() when empty != null:
return empty(_that.filtered);case TransactionListLoaded() when loaded != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( bool filtered)  empty,required TResult Function( List<TransactionDay> days,  TransactionTotals totals)  loaded,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case TransactionListLoading():
return loading();case TransactionListEmpty():
return empty(_that.filtered);case TransactionListLoaded():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( bool filtered)?  empty,TResult? Function( List<TransactionDay> days,  TransactionTotals totals)?  loaded,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case TransactionListLoading() when loading != null:
return loading();case TransactionListEmpty() when empty != null:
return empty(_that.filtered);case TransactionListLoaded() when loaded != null:
return loaded(_that.days,_that.totals);case TransactionListFailure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class TransactionListLoading implements TransactionListView {
  const TransactionListLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionListLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionListView.loading()';
}


}




/// @nodoc


class TransactionListEmpty implements TransactionListView {
  const TransactionListEmpty({required this.filtered});
  

 final  bool filtered;

/// Create a copy of TransactionListView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionListEmptyCopyWith<TransactionListEmpty> get copyWith => _$TransactionListEmptyCopyWithImpl<TransactionListEmpty>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionListEmpty&&(identical(other.filtered, filtered) || other.filtered == filtered));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filtered);
}

@override
String toString() {
    return 'TransactionListView.empty(filtered: $filtered)';
}


}

/// @nodoc
abstract mixin class $TransactionListEmptyCopyWith<$Res> implements $TransactionListViewCopyWith<$Res> {
  factory $TransactionListEmptyCopyWith(TransactionListEmpty value, $Res Function(TransactionListEmpty) _then) = _$TransactionListEmptyCopyWithImpl;
@useResult
$Res call({
 bool filtered
});




}
/// @nodoc
class _$TransactionListEmptyCopyWithImpl<$Res>
    implements $TransactionListEmptyCopyWith<$Res> {
  _$TransactionListEmptyCopyWithImpl(this._self, this._then);

  final TransactionListEmpty _self;
  final $Res Function(TransactionListEmpty) _then;

/// Create a copy of TransactionListView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filtered = null,}) {
  return _then(TransactionListEmpty(
filtered: null == filtered ? _self.filtered : filtered // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class TransactionListLoaded implements TransactionListView {
  const TransactionListLoaded({required  List<TransactionDay> days, required this.totals}): _days = days;
  

 final  List<TransactionDay> _days;
 List<TransactionDay> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

 final  TransactionTotals totals;

/// Create a copy of TransactionListView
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
    return 'TransactionListView.loaded(days: $days, totals: $totals)';
}


}

/// @nodoc
abstract mixin class $TransactionListLoadedCopyWith<$Res> implements $TransactionListViewCopyWith<$Res> {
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

/// Create a copy of TransactionListView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? days = null,Object? totals = null,}) {
  return _then(TransactionListLoaded(
days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<TransactionDay>,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as TransactionTotals,
  ));
}

/// Create a copy of TransactionListView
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


class TransactionListFailure implements TransactionListView {
  const TransactionListFailure(this.message);
  

 final  String message;

/// Create a copy of TransactionListView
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
    return 'TransactionListView.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class $TransactionListFailureCopyWith<$Res> implements $TransactionListViewCopyWith<$Res> {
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

/// Create a copy of TransactionListView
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
