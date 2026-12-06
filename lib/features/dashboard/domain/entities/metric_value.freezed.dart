// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'metric_value.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MetricValue {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MetricValue);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'MetricValue()';
}


}

/// @nodoc
class $MetricValueCopyWith<$Res>  {
$MetricValueCopyWith(MetricValue _, $Res Function(MetricValue) __);
}


/// Adds pattern-matching-related methods to [MetricValue].
extension MetricValuePatterns on MetricValue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MoneyMetric value)?  money,TResult Function( RatioMetric value)?  ratio,TResult Function( CountMetric value)?  count,TResult Function( NotAvailableMetric value)?  notAvailable,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MoneyMetric() when money != null:
return money(_that);case RatioMetric() when ratio != null:
return ratio(_that);case CountMetric() when count != null:
return count(_that);case NotAvailableMetric() when notAvailable != null:
return notAvailable(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MoneyMetric value)  money,required TResult Function( RatioMetric value)  ratio,required TResult Function( CountMetric value)  count,required TResult Function( NotAvailableMetric value)  notAvailable,}){
final _that = this;
switch (_that) {
case MoneyMetric():
return money(_that);case RatioMetric():
return ratio(_that);case CountMetric():
return count(_that);case NotAvailableMetric():
return notAvailable(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MoneyMetric value)?  money,TResult? Function( RatioMetric value)?  ratio,TResult? Function( CountMetric value)?  count,TResult? Function( NotAvailableMetric value)?  notAvailable,}){
final _that = this;
switch (_that) {
case MoneyMetric() when money != null:
return money(_that);case RatioMetric() when ratio != null:
return ratio(_that);case CountMetric() when count != null:
return count(_that);case NotAvailableMetric() when notAvailable != null:
return notAvailable(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Money amount)?  money,TResult Function( double value)?  ratio,TResult Function( int value)?  count,TResult Function( String reason)?  notAvailable,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MoneyMetric() when money != null:
return money(_that.amount);case RatioMetric() when ratio != null:
return ratio(_that.value);case CountMetric() when count != null:
return count(_that.value);case NotAvailableMetric() when notAvailable != null:
return notAvailable(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Money amount)  money,required TResult Function( double value)  ratio,required TResult Function( int value)  count,required TResult Function( String reason)  notAvailable,}) {final _that = this;
switch (_that) {
case MoneyMetric():
return money(_that.amount);case RatioMetric():
return ratio(_that.value);case CountMetric():
return count(_that.value);case NotAvailableMetric():
return notAvailable(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Money amount)?  money,TResult? Function( double value)?  ratio,TResult? Function( int value)?  count,TResult? Function( String reason)?  notAvailable,}) {final _that = this;
switch (_that) {
case MoneyMetric() when money != null:
return money(_that.amount);case RatioMetric() when ratio != null:
return ratio(_that.value);case CountMetric() when count != null:
return count(_that.value);case NotAvailableMetric() when notAvailable != null:
return notAvailable(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class MoneyMetric implements MetricValue {
  const MoneyMetric(this.amount);
  

 final  Money amount;

/// Create a copy of MetricValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MoneyMetricCopyWith<MoneyMetric> get copyWith => _$MoneyMetricCopyWithImpl<MoneyMetric>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MoneyMetric&&(identical(other.amount, amount) || other.amount == amount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,amount);
}

@override
String toString() {
    return 'MetricValue.money(amount: $amount)';
}


}

/// @nodoc
abstract mixin class $MoneyMetricCopyWith<$Res> implements $MetricValueCopyWith<$Res> {
  factory $MoneyMetricCopyWith(MoneyMetric value, $Res Function(MoneyMetric) _then) = _$MoneyMetricCopyWithImpl;
@useResult
$Res call({
 Money amount
});


$MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class _$MoneyMetricCopyWithImpl<$Res>
    implements $MoneyMetricCopyWith<$Res> {
  _$MoneyMetricCopyWithImpl(this._self, this._then);

  final MoneyMetric _self;
  final $Res Function(MoneyMetric) _then;

/// Create a copy of MetricValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? amount = null,}) {
  return _then(MoneyMetric(
null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}

/// Create a copy of MetricValue
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get amount {
  
  return $MoneyCopyWith<$Res>(_self.amount, (value) {
    return _then(_self.copyWith(amount: value));
  });
}
}

/// @nodoc


class RatioMetric implements MetricValue {
  const RatioMetric(this.value);
  

 final  double value;

/// Create a copy of MetricValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RatioMetricCopyWith<RatioMetric> get copyWith => _$RatioMetricCopyWithImpl<RatioMetric>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RatioMetric&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'MetricValue.ratio(value: $value)';
}


}

/// @nodoc
abstract mixin class $RatioMetricCopyWith<$Res> implements $MetricValueCopyWith<$Res> {
  factory $RatioMetricCopyWith(RatioMetric value, $Res Function(RatioMetric) _then) = _$RatioMetricCopyWithImpl;
@useResult
$Res call({
 double value
});




}
/// @nodoc
class _$RatioMetricCopyWithImpl<$Res>
    implements $RatioMetricCopyWith<$Res> {
  _$RatioMetricCopyWithImpl(this._self, this._then);

  final RatioMetric _self;
  final $Res Function(RatioMetric) _then;

/// Create a copy of MetricValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(RatioMetric(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class CountMetric implements MetricValue {
  const CountMetric(this.value);
  

 final  int value;

/// Create a copy of MetricValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CountMetricCopyWith<CountMetric> get copyWith => _$CountMetricCopyWithImpl<CountMetric>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CountMetric&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'MetricValue.count(value: $value)';
}


}

/// @nodoc
abstract mixin class $CountMetricCopyWith<$Res> implements $MetricValueCopyWith<$Res> {
  factory $CountMetricCopyWith(CountMetric value, $Res Function(CountMetric) _then) = _$CountMetricCopyWithImpl;
@useResult
$Res call({
 int value
});




}
/// @nodoc
class _$CountMetricCopyWithImpl<$Res>
    implements $CountMetricCopyWith<$Res> {
  _$CountMetricCopyWithImpl(this._self, this._then);

  final CountMetric _self;
  final $Res Function(CountMetric) _then;

/// Create a copy of MetricValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? value = null,}) {
  return _then(CountMetric(
null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class NotAvailableMetric implements MetricValue {
  const NotAvailableMetric(this.reason);
  

 final  String reason;

/// Create a copy of MetricValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotAvailableMetricCopyWith<NotAvailableMetric> get copyWith => _$NotAvailableMetricCopyWithImpl<NotAvailableMetric>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotAvailableMetric&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'MetricValue.notAvailable(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $NotAvailableMetricCopyWith<$Res> implements $MetricValueCopyWith<$Res> {
  factory $NotAvailableMetricCopyWith(NotAvailableMetric value, $Res Function(NotAvailableMetric) _then) = _$NotAvailableMetricCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$NotAvailableMetricCopyWithImpl<$Res>
    implements $NotAvailableMetricCopyWith<$Res> {
  _$NotAvailableMetricCopyWithImpl(this._self, this._then);

  final NotAvailableMetric _self;
  final $Res Function(NotAvailableMetric) _then;

/// Create a copy of MetricValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(NotAvailableMetric(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$MetricResult {

 String get label; MetricValue get value;
/// Create a copy of MetricResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MetricResultCopyWith<MetricResult> get copyWith => _$MetricResultCopyWithImpl<MetricResult>(this as MetricResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MetricResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MetricResult&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as MetricResult;
  return Object.hash(runtimeType,_this.label,_this.value);
}

@override
String toString() {
  final _this = this as MetricResult;
  return 'MetricResult(label: ${_this.label}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $MetricResultCopyWith<$Res>  {
  factory $MetricResultCopyWith(MetricResult value, $Res Function(MetricResult) _then) = _$MetricResultCopyWithImpl;
@useResult
$Res call({
 String label, MetricValue value
});


$MetricValueCopyWith<$Res> get value;

}
/// @nodoc
class _$MetricResultCopyWithImpl<$Res>
    implements $MetricResultCopyWith<$Res> {
  _$MetricResultCopyWithImpl(this._self, this._then);

  final MetricResult _self;
  final $Res Function(MetricResult) _then;

/// Create a copy of MetricResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? value = null,}) {
  return _then(MetricResult(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as MetricValue,
  ));
}
/// Create a copy of MetricResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MetricValueCopyWith<$Res> get value {
  
  return $MetricValueCopyWith<$Res>(_self.value, (value) {
    return _then(_self.copyWith(value: value));
  });
}
}


/// Adds pattern-matching-related methods to [MetricResult].
extension MetricResultPatterns on MetricResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MetricResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MetricResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MetricResult value)  $default,){
final _that = this;
switch (_that) {
case _MetricResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MetricResult value)?  $default,){
final _that = this;
switch (_that) {
case _MetricResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  MetricValue value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MetricResult() when $default != null:
return $default(_that.label,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  MetricValue value)  $default,) {final _that = this;
switch (_that) {
case _MetricResult():
return $default(_that.label,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  MetricValue value)?  $default,) {final _that = this;
switch (_that) {
case _MetricResult() when $default != null:
return $default(_that.label,_that.value);case _:
  return null;

}
}

}

/// @nodoc


class _MetricResult implements MetricResult {
  const _MetricResult({required this.label, required this.value});
  

@override final  String label;
@override final  MetricValue value;

/// Create a copy of MetricResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MetricResultCopyWith<_MetricResult> get copyWith => __$MetricResultCopyWithImpl<_MetricResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MetricResult&&(identical(other.label, label) || other.label == label)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,label,value);
}

@override
String toString() {
    return 'MetricResult(label: $label, value: $value)';
}


}

/// @nodoc
abstract mixin class _$MetricResultCopyWith<$Res> implements $MetricResultCopyWith<$Res> {
  factory _$MetricResultCopyWith(_MetricResult value, $Res Function(_MetricResult) _then) = __$MetricResultCopyWithImpl;
@override @useResult
$Res call({
 String label, MetricValue value
});


@override $MetricValueCopyWith<$Res> get value;

}
/// @nodoc
class __$MetricResultCopyWithImpl<$Res>
    implements _$MetricResultCopyWith<$Res> {
  __$MetricResultCopyWithImpl(this._self, this._then);

  final _MetricResult _self;
  final $Res Function(_MetricResult) _then;

/// Create a copy of MetricResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? value = null,}) {
  return _then(_MetricResult(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as MetricValue,
  ));
}

/// Create a copy of MetricResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MetricValueCopyWith<$Res> get value {
  
  return $MetricValueCopyWith<$Res>(_self.value, (value) {
    return _then(_self.copyWith(value: value));
  });
}
}

// dart format on
