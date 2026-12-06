// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'budgets_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BudgetsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BudgetsState()';
}


}

/// @nodoc
class $BudgetsStateCopyWith<$Res>  {
$BudgetsStateCopyWith(BudgetsState _, $Res Function(BudgetsState) __);
}


/// Adds pattern-matching-related methods to [BudgetsState].
extension BudgetsStatePatterns on BudgetsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BudgetsLoading value)?  loading,TResult Function( BudgetsEmpty value)?  empty,TResult Function( BudgetsLoaded value)?  loaded,TResult Function( BudgetsFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BudgetsLoading() when loading != null:
return loading(_that);case BudgetsEmpty() when empty != null:
return empty(_that);case BudgetsLoaded() when loaded != null:
return loaded(_that);case BudgetsFailure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BudgetsLoading value)  loading,required TResult Function( BudgetsEmpty value)  empty,required TResult Function( BudgetsLoaded value)  loaded,required TResult Function( BudgetsFailure value)  failure,}){
final _that = this;
switch (_that) {
case BudgetsLoading():
return loading(_that);case BudgetsEmpty():
return empty(_that);case BudgetsLoaded():
return loaded(_that);case BudgetsFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BudgetsLoading value)?  loading,TResult? Function( BudgetsEmpty value)?  empty,TResult? Function( BudgetsLoaded value)?  loaded,TResult? Function( BudgetsFailure value)?  failure,}){
final _that = this;
switch (_that) {
case BudgetsLoading() when loading != null:
return loading(_that);case BudgetsEmpty() when empty != null:
return empty(_that);case BudgetsLoaded() when loaded != null:
return loaded(_that);case BudgetsFailure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( List<CategoryEntity> unbudgetedCategories)?  empty,TResult Function( List<BudgetProgress> progress,  List<CategoryEntity> unbudgetedCategories)?  loaded,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BudgetsLoading() when loading != null:
return loading();case BudgetsEmpty() when empty != null:
return empty(_that.unbudgetedCategories);case BudgetsLoaded() when loaded != null:
return loaded(_that.progress,_that.unbudgetedCategories);case BudgetsFailure() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( List<CategoryEntity> unbudgetedCategories)  empty,required TResult Function( List<BudgetProgress> progress,  List<CategoryEntity> unbudgetedCategories)  loaded,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case BudgetsLoading():
return loading();case BudgetsEmpty():
return empty(_that.unbudgetedCategories);case BudgetsLoaded():
return loaded(_that.progress,_that.unbudgetedCategories);case BudgetsFailure():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( List<CategoryEntity> unbudgetedCategories)?  empty,TResult? Function( List<BudgetProgress> progress,  List<CategoryEntity> unbudgetedCategories)?  loaded,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case BudgetsLoading() when loading != null:
return loading();case BudgetsEmpty() when empty != null:
return empty(_that.unbudgetedCategories);case BudgetsLoaded() when loaded != null:
return loaded(_that.progress,_that.unbudgetedCategories);case BudgetsFailure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class BudgetsLoading implements BudgetsState {
  const BudgetsLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BudgetsState.loading()';
}


}




/// @nodoc


class BudgetsEmpty implements BudgetsState {
  const BudgetsEmpty({required  List<CategoryEntity> unbudgetedCategories}): _unbudgetedCategories = unbudgetedCategories;
  

 final  List<CategoryEntity> _unbudgetedCategories;
 List<CategoryEntity> get unbudgetedCategories {
  if (_unbudgetedCategories is EqualUnmodifiableListView) return _unbudgetedCategories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_unbudgetedCategories);
}


/// Create a copy of BudgetsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BudgetsEmptyCopyWith<BudgetsEmpty> get copyWith => _$BudgetsEmptyCopyWithImpl<BudgetsEmpty>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetsEmpty&&const DeepCollectionEquality().equals(other.unbudgetedCategories, _unbudgetedCategories));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_unbudgetedCategories));
}

@override
String toString() {
    return 'BudgetsState.empty(unbudgetedCategories: $unbudgetedCategories)';
}


}

/// @nodoc
abstract mixin class $BudgetsEmptyCopyWith<$Res> implements $BudgetsStateCopyWith<$Res> {
  factory $BudgetsEmptyCopyWith(BudgetsEmpty value, $Res Function(BudgetsEmpty) _then) = _$BudgetsEmptyCopyWithImpl;
@useResult
$Res call({
 List<CategoryEntity> unbudgetedCategories
});




}
/// @nodoc
class _$BudgetsEmptyCopyWithImpl<$Res>
    implements $BudgetsEmptyCopyWith<$Res> {
  _$BudgetsEmptyCopyWithImpl(this._self, this._then);

  final BudgetsEmpty _self;
  final $Res Function(BudgetsEmpty) _then;

/// Create a copy of BudgetsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? unbudgetedCategories = null,}) {
  return _then(BudgetsEmpty(
unbudgetedCategories: null == unbudgetedCategories ? _self._unbudgetedCategories : unbudgetedCategories // ignore: cast_nullable_to_non_nullable
as List<CategoryEntity>,
  ));
}


}

/// @nodoc


class BudgetsLoaded implements BudgetsState {
  const BudgetsLoaded({required  List<BudgetProgress> progress, required  List<CategoryEntity> unbudgetedCategories}): _progress = progress,_unbudgetedCategories = unbudgetedCategories;
  

 final  List<BudgetProgress> _progress;
 List<BudgetProgress> get progress {
  if (_progress is EqualUnmodifiableListView) return _progress;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_progress);
}

/// Expense categories that have no budget yet.
 final  List<CategoryEntity> _unbudgetedCategories;
/// Expense categories that have no budget yet.
 List<CategoryEntity> get unbudgetedCategories {
  if (_unbudgetedCategories is EqualUnmodifiableListView) return _unbudgetedCategories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_unbudgetedCategories);
}


/// Create a copy of BudgetsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BudgetsLoadedCopyWith<BudgetsLoaded> get copyWith => _$BudgetsLoadedCopyWithImpl<BudgetsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetsLoaded&&const DeepCollectionEquality().equals(other.progress, _progress)&&const DeepCollectionEquality().equals(other.unbudgetedCategories, _unbudgetedCategories));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_progress),const DeepCollectionEquality().hash(_unbudgetedCategories));
}

@override
String toString() {
    return 'BudgetsState.loaded(progress: $progress, unbudgetedCategories: $unbudgetedCategories)';
}


}

/// @nodoc
abstract mixin class $BudgetsLoadedCopyWith<$Res> implements $BudgetsStateCopyWith<$Res> {
  factory $BudgetsLoadedCopyWith(BudgetsLoaded value, $Res Function(BudgetsLoaded) _then) = _$BudgetsLoadedCopyWithImpl;
@useResult
$Res call({
 List<BudgetProgress> progress, List<CategoryEntity> unbudgetedCategories
});




}
/// @nodoc
class _$BudgetsLoadedCopyWithImpl<$Res>
    implements $BudgetsLoadedCopyWith<$Res> {
  _$BudgetsLoadedCopyWithImpl(this._self, this._then);

  final BudgetsLoaded _self;
  final $Res Function(BudgetsLoaded) _then;

/// Create a copy of BudgetsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? progress = null,Object? unbudgetedCategories = null,}) {
  return _then(BudgetsLoaded(
progress: null == progress ? _self._progress : progress // ignore: cast_nullable_to_non_nullable
as List<BudgetProgress>,unbudgetedCategories: null == unbudgetedCategories ? _self._unbudgetedCategories : unbudgetedCategories // ignore: cast_nullable_to_non_nullable
as List<CategoryEntity>,
  ));
}


}

/// @nodoc


class BudgetsFailure implements BudgetsState {
  const BudgetsFailure(this.message);
  

 final  String message;

/// Create a copy of BudgetsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BudgetsFailureCopyWith<BudgetsFailure> get copyWith => _$BudgetsFailureCopyWithImpl<BudgetsFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BudgetsFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'BudgetsState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class $BudgetsFailureCopyWith<$Res> implements $BudgetsStateCopyWith<$Res> {
  factory $BudgetsFailureCopyWith(BudgetsFailure value, $Res Function(BudgetsFailure) _then) = _$BudgetsFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$BudgetsFailureCopyWithImpl<$Res>
    implements $BudgetsFailureCopyWith<$Res> {
  _$BudgetsFailureCopyWithImpl(this._self, this._then);

  final BudgetsFailure _self;
  final $Res Function(BudgetsFailure) _then;

/// Create a copy of BudgetsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(BudgetsFailure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
