// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionFormState {

 TransactionFormStatus get status; int? get id; TransactionType get type; String get amountText; int? get categoryId; DateTime get date; DateTime get latestAllowedDate; String get note;/// Categories that can be picked, of both types.
 List<Category> get categories; String? get amountError; String? get errorMessage;
/// Create a copy of TransactionFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionFormStateCopyWith<TransactionFormState> get copyWith => _$TransactionFormStateCopyWithImpl<TransactionFormState>(this as TransactionFormState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TransactionFormState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFormState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.amountText, _this.amountText) || other.amountText == _this.amountText)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.latestAllowedDate, _this.latestAllowedDate) || other.latestAllowedDate == _this.latestAllowedDate)&&(identical(other.note, _this.note) || other.note == _this.note)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&(identical(other.amountError, _this.amountError) || other.amountError == _this.amountError)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as TransactionFormState;
  return Object.hash(runtimeType,_this.status,_this.id,_this.type,_this.amountText,_this.categoryId,_this.date,_this.latestAllowedDate,_this.note,const DeepCollectionEquality().hash(_this.categories),_this.amountError,_this.errorMessage);
}

@override
String toString() {
  final _this = this as TransactionFormState;
  return 'TransactionFormState(status: ${_this.status}, id: ${_this.id}, type: ${_this.type}, amountText: ${_this.amountText}, categoryId: ${_this.categoryId}, date: ${_this.date}, latestAllowedDate: ${_this.latestAllowedDate}, note: ${_this.note}, categories: ${_this.categories}, amountError: ${_this.amountError}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $TransactionFormStateCopyWith<$Res>  {
  factory $TransactionFormStateCopyWith(TransactionFormState value, $Res Function(TransactionFormState) _then) = _$TransactionFormStateCopyWithImpl;
@useResult
$Res call({
 TransactionFormStatus status, int? id, TransactionType type, String amountText, int? categoryId, DateTime date, DateTime latestAllowedDate, String note, List<Category> categories, String? amountError, String? errorMessage
});




}
/// @nodoc
class _$TransactionFormStateCopyWithImpl<$Res>
    implements $TransactionFormStateCopyWith<$Res> {
  _$TransactionFormStateCopyWithImpl(this._self, this._then);

  final TransactionFormState _self;
  final $Res Function(TransactionFormState) _then;

/// Create a copy of TransactionFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? id = freezed,Object? type = null,Object? amountText = null,Object? categoryId = freezed,Object? date = null,Object? latestAllowedDate = null,Object? note = null,Object? categories = null,Object? amountError = freezed,Object? errorMessage = freezed,}) {
  return _then(TransactionFormState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionFormStatus,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,amountText: null == amountText ? _self.amountText : amountText // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,latestAllowedDate: null == latestAllowedDate ? _self.latestAllowedDate : latestAllowedDate // ignore: cast_nullable_to_non_nullable
as DateTime,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<Category>,amountError: freezed == amountError ? _self.amountError : amountError // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TransactionFormState].
extension TransactionFormStatePatterns on TransactionFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TransactionFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TransactionFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TransactionFormState value)  $default,){
final _that = this;
switch (_that) {
case _TransactionFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TransactionFormState value)?  $default,){
final _that = this;
switch (_that) {
case _TransactionFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TransactionFormStatus status,  int? id,  TransactionType type,  String amountText,  int? categoryId,  DateTime date,  DateTime latestAllowedDate,  String note,  List<Category> categories,  String? amountError,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionFormState() when $default != null:
return $default(_that.status,_that.id,_that.type,_that.amountText,_that.categoryId,_that.date,_that.latestAllowedDate,_that.note,_that.categories,_that.amountError,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TransactionFormStatus status,  int? id,  TransactionType type,  String amountText,  int? categoryId,  DateTime date,  DateTime latestAllowedDate,  String note,  List<Category> categories,  String? amountError,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _TransactionFormState():
return $default(_that.status,_that.id,_that.type,_that.amountText,_that.categoryId,_that.date,_that.latestAllowedDate,_that.note,_that.categories,_that.amountError,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TransactionFormStatus status,  int? id,  TransactionType type,  String amountText,  int? categoryId,  DateTime date,  DateTime latestAllowedDate,  String note,  List<Category> categories,  String? amountError,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _TransactionFormState() when $default != null:
return $default(_that.status,_that.id,_that.type,_that.amountText,_that.categoryId,_that.date,_that.latestAllowedDate,_that.note,_that.categories,_that.amountError,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionFormState extends TransactionFormState {
  const _TransactionFormState({this.status = TransactionFormStatus.loading, this.id, this.type = TransactionType.expense, this.amountText = '', this.categoryId, required this.date, required this.latestAllowedDate, this.note = '',  List<Category> categories = const [], this.amountError, this.errorMessage}): _categories = categories,super._();
  

@override@JsonKey() final  TransactionFormStatus status;
@override final  int? id;
@override@JsonKey() final  TransactionType type;
@override@JsonKey() final  String amountText;
@override final  int? categoryId;
@override final  DateTime date;
@override final  DateTime latestAllowedDate;
@override@JsonKey() final  String note;
/// Categories that can be picked, of both types.
 final  List<Category> _categories;
/// Categories that can be picked, of both types.
@override@JsonKey() List<Category> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override final  String? amountError;
@override final  String? errorMessage;

/// Create a copy of TransactionFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionFormStateCopyWith<_TransactionFormState> get copyWith => __$TransactionFormStateCopyWithImpl<_TransactionFormState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionFormState&&(identical(other.status, status) || other.status == status)&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.amountText, amountText) || other.amountText == amountText)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.date, date) || other.date == date)&&(identical(other.latestAllowedDate, latestAllowedDate) || other.latestAllowedDate == latestAllowedDate)&&(identical(other.note, note) || other.note == note)&&const DeepCollectionEquality().equals(other.categories, _categories)&&(identical(other.amountError, amountError) || other.amountError == amountError)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,id,type,amountText,categoryId,date,latestAllowedDate,note,const DeepCollectionEquality().hash(_categories),amountError,errorMessage);
}

@override
String toString() {
    return 'TransactionFormState(status: $status, id: $id, type: $type, amountText: $amountText, categoryId: $categoryId, date: $date, latestAllowedDate: $latestAllowedDate, note: $note, categories: $categories, amountError: $amountError, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$TransactionFormStateCopyWith<$Res> implements $TransactionFormStateCopyWith<$Res> {
  factory _$TransactionFormStateCopyWith(_TransactionFormState value, $Res Function(_TransactionFormState) _then) = __$TransactionFormStateCopyWithImpl;
@override @useResult
$Res call({
 TransactionFormStatus status, int? id, TransactionType type, String amountText, int? categoryId, DateTime date, DateTime latestAllowedDate, String note, List<Category> categories, String? amountError, String? errorMessage
});




}
/// @nodoc
class __$TransactionFormStateCopyWithImpl<$Res>
    implements _$TransactionFormStateCopyWith<$Res> {
  __$TransactionFormStateCopyWithImpl(this._self, this._then);

  final _TransactionFormState _self;
  final $Res Function(_TransactionFormState) _then;

/// Create a copy of TransactionFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? id = freezed,Object? type = null,Object? amountText = null,Object? categoryId = freezed,Object? date = null,Object? latestAllowedDate = null,Object? note = null,Object? categories = null,Object? amountError = freezed,Object? errorMessage = freezed,}) {
  return _then(_TransactionFormState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionFormStatus,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,amountText: null == amountText ? _self.amountText : amountText // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,latestAllowedDate: null == latestAllowedDate ? _self.latestAllowedDate : latestAllowedDate // ignore: cast_nullable_to_non_nullable
as DateTime,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<Category>,amountError: freezed == amountError ? _self.amountError : amountError // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
