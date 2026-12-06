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

 TransactionFormStatus get status; int? get id; TransactionType get type; String get title; String get amountText; int? get categoryId; DateTime get transactionDate; DateTime get latestAllowedDate; String get description;/// Categories that can be picked, of both types.
 List<CategoryEntity> get categories;/// Messages keyed by `TransactionFields` names.
 Map<String, String> get fieldErrors;/// A problem not tied to one field, e.g. a storage failure.
 String? get errorMessage;
/// Create a copy of TransactionFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionFormStateCopyWith<TransactionFormState> get copyWith => _$TransactionFormStateCopyWithImpl<TransactionFormState>(this as TransactionFormState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TransactionFormState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionFormState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.amountText, _this.amountText) || other.amountText == _this.amountText)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.transactionDate, _this.transactionDate) || other.transactionDate == _this.transactionDate)&&(identical(other.latestAllowedDate, _this.latestAllowedDate) || other.latestAllowedDate == _this.latestAllowedDate)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&const DeepCollectionEquality().equals(other.fieldErrors, _this.fieldErrors)&&(identical(other.errorMessage, _this.errorMessage) || other.errorMessage == _this.errorMessage));
}


@override
int get hashCode {
  final _this = this as TransactionFormState;
  return Object.hash(runtimeType,_this.status,_this.id,_this.type,_this.title,_this.amountText,_this.categoryId,_this.transactionDate,_this.latestAllowedDate,_this.description,const DeepCollectionEquality().hash(_this.categories),const DeepCollectionEquality().hash(_this.fieldErrors),_this.errorMessage);
}

@override
String toString() {
  final _this = this as TransactionFormState;
  return 'TransactionFormState(status: ${_this.status}, id: ${_this.id}, type: ${_this.type}, title: ${_this.title}, amountText: ${_this.amountText}, categoryId: ${_this.categoryId}, transactionDate: ${_this.transactionDate}, latestAllowedDate: ${_this.latestAllowedDate}, description: ${_this.description}, categories: ${_this.categories}, fieldErrors: ${_this.fieldErrors}, errorMessage: ${_this.errorMessage})';
}


}

/// @nodoc
abstract mixin class $TransactionFormStateCopyWith<$Res>  {
  factory $TransactionFormStateCopyWith(TransactionFormState value, $Res Function(TransactionFormState) _then) = _$TransactionFormStateCopyWithImpl;
@useResult
$Res call({
 TransactionFormStatus status, int? id, TransactionType type, String title, String amountText, int? categoryId, DateTime transactionDate, DateTime latestAllowedDate, String description, List<CategoryEntity> categories, Map<String, String> fieldErrors, String? errorMessage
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
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? id = freezed,Object? type = null,Object? title = null,Object? amountText = null,Object? categoryId = freezed,Object? transactionDate = null,Object? latestAllowedDate = null,Object? description = null,Object? categories = null,Object? fieldErrors = null,Object? errorMessage = freezed,}) {
  return _then(TransactionFormState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionFormStatus,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,amountText: null == amountText ? _self.amountText : amountText // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,transactionDate: null == transactionDate ? _self.transactionDate : transactionDate // ignore: cast_nullable_to_non_nullable
as DateTime,latestAllowedDate: null == latestAllowedDate ? _self.latestAllowedDate : latestAllowedDate // ignore: cast_nullable_to_non_nullable
as DateTime,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryEntity>,fieldErrors: null == fieldErrors ? _self.fieldErrors : fieldErrors // ignore: cast_nullable_to_non_nullable
as Map<String, String>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TransactionFormStatus status,  int? id,  TransactionType type,  String title,  String amountText,  int? categoryId,  DateTime transactionDate,  DateTime latestAllowedDate,  String description,  List<CategoryEntity> categories,  Map<String, String> fieldErrors,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TransactionFormState() when $default != null:
return $default(_that.status,_that.id,_that.type,_that.title,_that.amountText,_that.categoryId,_that.transactionDate,_that.latestAllowedDate,_that.description,_that.categories,_that.fieldErrors,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TransactionFormStatus status,  int? id,  TransactionType type,  String title,  String amountText,  int? categoryId,  DateTime transactionDate,  DateTime latestAllowedDate,  String description,  List<CategoryEntity> categories,  Map<String, String> fieldErrors,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _TransactionFormState():
return $default(_that.status,_that.id,_that.type,_that.title,_that.amountText,_that.categoryId,_that.transactionDate,_that.latestAllowedDate,_that.description,_that.categories,_that.fieldErrors,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TransactionFormStatus status,  int? id,  TransactionType type,  String title,  String amountText,  int? categoryId,  DateTime transactionDate,  DateTime latestAllowedDate,  String description,  List<CategoryEntity> categories,  Map<String, String> fieldErrors,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _TransactionFormState() when $default != null:
return $default(_that.status,_that.id,_that.type,_that.title,_that.amountText,_that.categoryId,_that.transactionDate,_that.latestAllowedDate,_that.description,_that.categories,_that.fieldErrors,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _TransactionFormState extends TransactionFormState {
  const _TransactionFormState({this.status = TransactionFormStatus.loading, this.id, this.type = TransactionType.expense, this.title = '', this.amountText = '', this.categoryId, required this.transactionDate, required this.latestAllowedDate, this.description = '',  List<CategoryEntity> categories = const [],  Map<String, String> fieldErrors = const {}, this.errorMessage}): _categories = categories,_fieldErrors = fieldErrors,super._();
  

@override@JsonKey() final  TransactionFormStatus status;
@override final  int? id;
@override@JsonKey() final  TransactionType type;
@override@JsonKey() final  String title;
@override@JsonKey() final  String amountText;
@override final  int? categoryId;
@override final  DateTime transactionDate;
@override final  DateTime latestAllowedDate;
@override@JsonKey() final  String description;
/// Categories that can be picked, of both types.
 final  List<CategoryEntity> _categories;
/// Categories that can be picked, of both types.
@override@JsonKey() List<CategoryEntity> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

/// Messages keyed by `TransactionFields` names.
 final  Map<String, String> _fieldErrors;
/// Messages keyed by `TransactionFields` names.
@override@JsonKey() Map<String, String> get fieldErrors {
  if (_fieldErrors is EqualUnmodifiableMapView) return _fieldErrors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_fieldErrors);
}

/// A problem not tied to one field, e.g. a storage failure.
@override final  String? errorMessage;

/// Create a copy of TransactionFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TransactionFormStateCopyWith<_TransactionFormState> get copyWith => __$TransactionFormStateCopyWithImpl<_TransactionFormState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransactionFormState&&(identical(other.status, status) || other.status == status)&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.amountText, amountText) || other.amountText == amountText)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.transactionDate, transactionDate) || other.transactionDate == transactionDate)&&(identical(other.latestAllowedDate, latestAllowedDate) || other.latestAllowedDate == latestAllowedDate)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.categories, _categories)&&const DeepCollectionEquality().equals(other.fieldErrors, _fieldErrors)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,id,type,title,amountText,categoryId,transactionDate,latestAllowedDate,description,const DeepCollectionEquality().hash(_categories),const DeepCollectionEquality().hash(_fieldErrors),errorMessage);
}

@override
String toString() {
    return 'TransactionFormState(status: $status, id: $id, type: $type, title: $title, amountText: $amountText, categoryId: $categoryId, transactionDate: $transactionDate, latestAllowedDate: $latestAllowedDate, description: $description, categories: $categories, fieldErrors: $fieldErrors, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$TransactionFormStateCopyWith<$Res> implements $TransactionFormStateCopyWith<$Res> {
  factory _$TransactionFormStateCopyWith(_TransactionFormState value, $Res Function(_TransactionFormState) _then) = __$TransactionFormStateCopyWithImpl;
@override @useResult
$Res call({
 TransactionFormStatus status, int? id, TransactionType type, String title, String amountText, int? categoryId, DateTime transactionDate, DateTime latestAllowedDate, String description, List<CategoryEntity> categories, Map<String, String> fieldErrors, String? errorMessage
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
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? id = freezed,Object? type = null,Object? title = null,Object? amountText = null,Object? categoryId = freezed,Object? transactionDate = null,Object? latestAllowedDate = null,Object? description = null,Object? categories = null,Object? fieldErrors = null,Object? errorMessage = freezed,}) {
  return _then(_TransactionFormState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TransactionFormStatus,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TransactionType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,amountText: null == amountText ? _self.amountText : amountText // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,transactionDate: null == transactionDate ? _self.transactionDate : transactionDate // ignore: cast_nullable_to_non_nullable
as DateTime,latestAllowedDate: null == latestAllowedDate ? _self.latestAllowedDate : latestAllowedDate // ignore: cast_nullable_to_non_nullable
as DateTime,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<CategoryEntity>,fieldErrors: null == fieldErrors ? _self._fieldErrors : fieldErrors // ignore: cast_nullable_to_non_nullable
as Map<String, String>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
