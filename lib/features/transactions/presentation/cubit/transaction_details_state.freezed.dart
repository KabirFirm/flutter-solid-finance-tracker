// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transaction_details_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TransactionDetailsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionDetailsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionDetailsState()';
}


}

/// @nodoc
class $TransactionDetailsStateCopyWith<$Res>  {
$TransactionDetailsStateCopyWith(TransactionDetailsState _, $Res Function(TransactionDetailsState) __);
}


/// Adds pattern-matching-related methods to [TransactionDetailsState].
extension TransactionDetailsStatePatterns on TransactionDetailsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TransactionDetailsLoading value)?  loading,TResult Function( TransactionDetailsLoaded value)?  loaded,TResult Function( TransactionDetailsNotFound value)?  notFound,TResult Function( TransactionDetailsFailure value)?  failure,TResult Function( TransactionDetailsDeleted value)?  deleted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TransactionDetailsLoading() when loading != null:
return loading(_that);case TransactionDetailsLoaded() when loaded != null:
return loaded(_that);case TransactionDetailsNotFound() when notFound != null:
return notFound(_that);case TransactionDetailsFailure() when failure != null:
return failure(_that);case TransactionDetailsDeleted() when deleted != null:
return deleted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TransactionDetailsLoading value)  loading,required TResult Function( TransactionDetailsLoaded value)  loaded,required TResult Function( TransactionDetailsNotFound value)  notFound,required TResult Function( TransactionDetailsFailure value)  failure,required TResult Function( TransactionDetailsDeleted value)  deleted,}){
final _that = this;
switch (_that) {
case TransactionDetailsLoading():
return loading(_that);case TransactionDetailsLoaded():
return loaded(_that);case TransactionDetailsNotFound():
return notFound(_that);case TransactionDetailsFailure():
return failure(_that);case TransactionDetailsDeleted():
return deleted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TransactionDetailsLoading value)?  loading,TResult? Function( TransactionDetailsLoaded value)?  loaded,TResult? Function( TransactionDetailsNotFound value)?  notFound,TResult? Function( TransactionDetailsFailure value)?  failure,TResult? Function( TransactionDetailsDeleted value)?  deleted,}){
final _that = this;
switch (_that) {
case TransactionDetailsLoading() when loading != null:
return loading(_that);case TransactionDetailsLoaded() when loaded != null:
return loaded(_that);case TransactionDetailsNotFound() when notFound != null:
return notFound(_that);case TransactionDetailsFailure() when failure != null:
return failure(_that);case TransactionDetailsDeleted() when deleted != null:
return deleted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( CategorizedTransaction item)?  loaded,TResult Function()?  notFound,TResult Function( String message)?  failure,TResult Function( TransactionEntity transaction)?  deleted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TransactionDetailsLoading() when loading != null:
return loading();case TransactionDetailsLoaded() when loaded != null:
return loaded(_that.item);case TransactionDetailsNotFound() when notFound != null:
return notFound();case TransactionDetailsFailure() when failure != null:
return failure(_that.message);case TransactionDetailsDeleted() when deleted != null:
return deleted(_that.transaction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( CategorizedTransaction item)  loaded,required TResult Function()  notFound,required TResult Function( String message)  failure,required TResult Function( TransactionEntity transaction)  deleted,}) {final _that = this;
switch (_that) {
case TransactionDetailsLoading():
return loading();case TransactionDetailsLoaded():
return loaded(_that.item);case TransactionDetailsNotFound():
return notFound();case TransactionDetailsFailure():
return failure(_that.message);case TransactionDetailsDeleted():
return deleted(_that.transaction);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( CategorizedTransaction item)?  loaded,TResult? Function()?  notFound,TResult? Function( String message)?  failure,TResult? Function( TransactionEntity transaction)?  deleted,}) {final _that = this;
switch (_that) {
case TransactionDetailsLoading() when loading != null:
return loading();case TransactionDetailsLoaded() when loaded != null:
return loaded(_that.item);case TransactionDetailsNotFound() when notFound != null:
return notFound();case TransactionDetailsFailure() when failure != null:
return failure(_that.message);case TransactionDetailsDeleted() when deleted != null:
return deleted(_that.transaction);case _:
  return null;

}
}

}

/// @nodoc


class TransactionDetailsLoading implements TransactionDetailsState {
  const TransactionDetailsLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionDetailsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionDetailsState.loading()';
}


}




/// @nodoc


class TransactionDetailsLoaded implements TransactionDetailsState {
  const TransactionDetailsLoaded(this.item);
  

 final  CategorizedTransaction item;

/// Create a copy of TransactionDetailsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionDetailsLoadedCopyWith<TransactionDetailsLoaded> get copyWith => _$TransactionDetailsLoadedCopyWithImpl<TransactionDetailsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionDetailsLoaded&&(identical(other.item, item) || other.item == item));
}


@override
int get hashCode {
    return Object.hash(runtimeType,item);
}

@override
String toString() {
    return 'TransactionDetailsState.loaded(item: $item)';
}


}

/// @nodoc
abstract mixin class $TransactionDetailsLoadedCopyWith<$Res> implements $TransactionDetailsStateCopyWith<$Res> {
  factory $TransactionDetailsLoadedCopyWith(TransactionDetailsLoaded value, $Res Function(TransactionDetailsLoaded) _then) = _$TransactionDetailsLoadedCopyWithImpl;
@useResult
$Res call({
 CategorizedTransaction item
});


$CategorizedTransactionCopyWith<$Res> get item;

}
/// @nodoc
class _$TransactionDetailsLoadedCopyWithImpl<$Res>
    implements $TransactionDetailsLoadedCopyWith<$Res> {
  _$TransactionDetailsLoadedCopyWithImpl(this._self, this._then);

  final TransactionDetailsLoaded _self;
  final $Res Function(TransactionDetailsLoaded) _then;

/// Create a copy of TransactionDetailsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? item = null,}) {
  return _then(TransactionDetailsLoaded(
null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as CategorizedTransaction,
  ));
}

/// Create a copy of TransactionDetailsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CategorizedTransactionCopyWith<$Res> get item {
  
  return $CategorizedTransactionCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}
}

/// @nodoc


class TransactionDetailsNotFound implements TransactionDetailsState {
  const TransactionDetailsNotFound();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionDetailsNotFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TransactionDetailsState.notFound()';
}


}




/// @nodoc


class TransactionDetailsFailure implements TransactionDetailsState {
  const TransactionDetailsFailure(this.message);
  

 final  String message;

/// Create a copy of TransactionDetailsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionDetailsFailureCopyWith<TransactionDetailsFailure> get copyWith => _$TransactionDetailsFailureCopyWithImpl<TransactionDetailsFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionDetailsFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'TransactionDetailsState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class $TransactionDetailsFailureCopyWith<$Res> implements $TransactionDetailsStateCopyWith<$Res> {
  factory $TransactionDetailsFailureCopyWith(TransactionDetailsFailure value, $Res Function(TransactionDetailsFailure) _then) = _$TransactionDetailsFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$TransactionDetailsFailureCopyWithImpl<$Res>
    implements $TransactionDetailsFailureCopyWith<$Res> {
  _$TransactionDetailsFailureCopyWithImpl(this._self, this._then);

  final TransactionDetailsFailure _self;
  final $Res Function(TransactionDetailsFailure) _then;

/// Create a copy of TransactionDetailsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(TransactionDetailsFailure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class TransactionDetailsDeleted implements TransactionDetailsState {
  const TransactionDetailsDeleted(this.transaction);
  

 final  TransactionEntity transaction;

/// Create a copy of TransactionDetailsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransactionDetailsDeletedCopyWith<TransactionDetailsDeleted> get copyWith => _$TransactionDetailsDeletedCopyWithImpl<TransactionDetailsDeleted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransactionDetailsDeleted&&(identical(other.transaction, transaction) || other.transaction == transaction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,transaction);
}

@override
String toString() {
    return 'TransactionDetailsState.deleted(transaction: $transaction)';
}


}

/// @nodoc
abstract mixin class $TransactionDetailsDeletedCopyWith<$Res> implements $TransactionDetailsStateCopyWith<$Res> {
  factory $TransactionDetailsDeletedCopyWith(TransactionDetailsDeleted value, $Res Function(TransactionDetailsDeleted) _then) = _$TransactionDetailsDeletedCopyWithImpl;
@useResult
$Res call({
 TransactionEntity transaction
});


$TransactionEntityCopyWith<$Res> get transaction;

}
/// @nodoc
class _$TransactionDetailsDeletedCopyWithImpl<$Res>
    implements $TransactionDetailsDeletedCopyWith<$Res> {
  _$TransactionDetailsDeletedCopyWithImpl(this._self, this._then);

  final TransactionDetailsDeleted _self;
  final $Res Function(TransactionDetailsDeleted) _then;

/// Create a copy of TransactionDetailsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? transaction = null,}) {
  return _then(TransactionDetailsDeleted(
null == transaction ? _self.transaction : transaction // ignore: cast_nullable_to_non_nullable
as TransactionEntity,
  ));
}

/// Create a copy of TransactionDetailsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionEntityCopyWith<$Res> get transaction {
  
  return $TransactionEntityCopyWith<$Res>(_self.transaction, (value) {
    return _then(_self.copyWith(transaction: value));
  });
}
}

// dart format on
