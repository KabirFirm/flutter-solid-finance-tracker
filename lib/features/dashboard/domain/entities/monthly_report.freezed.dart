// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'monthly_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MonthlyReport {

 YearMonth get month; TransactionTotals get totals;/// Largest first.
 List<CategoryExpense> get expensesByCategory;/// One result per registered metric, in registration order.
 List<MetricResult> get metrics;/// The month's latest transactions, newest first, at most
/// `WatchMonthlyReport.recentCount`.
 List<CategorizedTransaction> get recent;
/// Create a copy of MonthlyReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthlyReportCopyWith<MonthlyReport> get copyWith => _$MonthlyReportCopyWithImpl<MonthlyReport>(this as MonthlyReport, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MonthlyReport;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthlyReport&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.totals, _this.totals) || other.totals == _this.totals)&&const DeepCollectionEquality().equals(other.expensesByCategory, _this.expensesByCategory)&&const DeepCollectionEquality().equals(other.metrics, _this.metrics)&&const DeepCollectionEquality().equals(other.recent, _this.recent));
}


@override
int get hashCode {
  final _this = this as MonthlyReport;
  return Object.hash(runtimeType,_this.month,_this.totals,const DeepCollectionEquality().hash(_this.expensesByCategory),const DeepCollectionEquality().hash(_this.metrics),const DeepCollectionEquality().hash(_this.recent));
}

@override
String toString() {
  final _this = this as MonthlyReport;
  return 'MonthlyReport(month: ${_this.month}, totals: ${_this.totals}, expensesByCategory: ${_this.expensesByCategory}, metrics: ${_this.metrics}, recent: ${_this.recent})';
}


}

/// @nodoc
abstract mixin class $MonthlyReportCopyWith<$Res>  {
  factory $MonthlyReportCopyWith(MonthlyReport value, $Res Function(MonthlyReport) _then) = _$MonthlyReportCopyWithImpl;
@useResult
$Res call({
 YearMonth month, TransactionTotals totals, List<CategoryExpense> expensesByCategory, List<MetricResult> metrics, List<CategorizedTransaction> recent
});


$YearMonthCopyWith<$Res> get month;$TransactionTotalsCopyWith<$Res> get totals;

}
/// @nodoc
class _$MonthlyReportCopyWithImpl<$Res>
    implements $MonthlyReportCopyWith<$Res> {
  _$MonthlyReportCopyWithImpl(this._self, this._then);

  final MonthlyReport _self;
  final $Res Function(MonthlyReport) _then;

/// Create a copy of MonthlyReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? totals = null,Object? expensesByCategory = null,Object? metrics = null,Object? recent = null,}) {
  return _then(MonthlyReport(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as YearMonth,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as TransactionTotals,expensesByCategory: null == expensesByCategory ? _self.expensesByCategory : expensesByCategory // ignore: cast_nullable_to_non_nullable
as List<CategoryExpense>,metrics: null == metrics ? _self.metrics : metrics // ignore: cast_nullable_to_non_nullable
as List<MetricResult>,recent: null == recent ? _self.recent : recent // ignore: cast_nullable_to_non_nullable
as List<CategorizedTransaction>,
  ));
}
/// Create a copy of MonthlyReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$YearMonthCopyWith<$Res> get month {
  
  return $YearMonthCopyWith<$Res>(_self.month, (value) {
    return _then(_self.copyWith(month: value));
  });
}/// Create a copy of MonthlyReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionTotalsCopyWith<$Res> get totals {
  
  return $TransactionTotalsCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}


/// Adds pattern-matching-related methods to [MonthlyReport].
extension MonthlyReportPatterns on MonthlyReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthlyReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthlyReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthlyReport value)  $default,){
final _that = this;
switch (_that) {
case _MonthlyReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthlyReport value)?  $default,){
final _that = this;
switch (_that) {
case _MonthlyReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( YearMonth month,  TransactionTotals totals,  List<CategoryExpense> expensesByCategory,  List<MetricResult> metrics,  List<CategorizedTransaction> recent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthlyReport() when $default != null:
return $default(_that.month,_that.totals,_that.expensesByCategory,_that.metrics,_that.recent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( YearMonth month,  TransactionTotals totals,  List<CategoryExpense> expensesByCategory,  List<MetricResult> metrics,  List<CategorizedTransaction> recent)  $default,) {final _that = this;
switch (_that) {
case _MonthlyReport():
return $default(_that.month,_that.totals,_that.expensesByCategory,_that.metrics,_that.recent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( YearMonth month,  TransactionTotals totals,  List<CategoryExpense> expensesByCategory,  List<MetricResult> metrics,  List<CategorizedTransaction> recent)?  $default,) {final _that = this;
switch (_that) {
case _MonthlyReport() when $default != null:
return $default(_that.month,_that.totals,_that.expensesByCategory,_that.metrics,_that.recent);case _:
  return null;

}
}

}

/// @nodoc


class _MonthlyReport implements MonthlyReport {
  const _MonthlyReport({required this.month, required this.totals, required  List<CategoryExpense> expensesByCategory, required  List<MetricResult> metrics,  List<CategorizedTransaction> recent = const []}): _expensesByCategory = expensesByCategory,_metrics = metrics,_recent = recent;
  

@override final  YearMonth month;
@override final  TransactionTotals totals;
/// Largest first.
 final  List<CategoryExpense> _expensesByCategory;
/// Largest first.
@override List<CategoryExpense> get expensesByCategory {
  if (_expensesByCategory is EqualUnmodifiableListView) return _expensesByCategory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_expensesByCategory);
}

/// One result per registered metric, in registration order.
 final  List<MetricResult> _metrics;
/// One result per registered metric, in registration order.
@override List<MetricResult> get metrics {
  if (_metrics is EqualUnmodifiableListView) return _metrics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_metrics);
}

/// The month's latest transactions, newest first, at most
/// `WatchMonthlyReport.recentCount`.
 final  List<CategorizedTransaction> _recent;
/// The month's latest transactions, newest first, at most
/// `WatchMonthlyReport.recentCount`.
@override@JsonKey() List<CategorizedTransaction> get recent {
  if (_recent is EqualUnmodifiableListView) return _recent;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recent);
}


/// Create a copy of MonthlyReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthlyReportCopyWith<_MonthlyReport> get copyWith => __$MonthlyReportCopyWithImpl<_MonthlyReport>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthlyReport&&(identical(other.month, month) || other.month == month)&&(identical(other.totals, totals) || other.totals == totals)&&const DeepCollectionEquality().equals(other.expensesByCategory, _expensesByCategory)&&const DeepCollectionEquality().equals(other.metrics, _metrics)&&const DeepCollectionEquality().equals(other.recent, _recent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,month,totals,const DeepCollectionEquality().hash(_expensesByCategory),const DeepCollectionEquality().hash(_metrics),const DeepCollectionEquality().hash(_recent));
}

@override
String toString() {
    return 'MonthlyReport(month: $month, totals: $totals, expensesByCategory: $expensesByCategory, metrics: $metrics, recent: $recent)';
}


}

/// @nodoc
abstract mixin class _$MonthlyReportCopyWith<$Res> implements $MonthlyReportCopyWith<$Res> {
  factory _$MonthlyReportCopyWith(_MonthlyReport value, $Res Function(_MonthlyReport) _then) = __$MonthlyReportCopyWithImpl;
@override @useResult
$Res call({
 YearMonth month, TransactionTotals totals, List<CategoryExpense> expensesByCategory, List<MetricResult> metrics, List<CategorizedTransaction> recent
});


@override $YearMonthCopyWith<$Res> get month;@override $TransactionTotalsCopyWith<$Res> get totals;

}
/// @nodoc
class __$MonthlyReportCopyWithImpl<$Res>
    implements _$MonthlyReportCopyWith<$Res> {
  __$MonthlyReportCopyWithImpl(this._self, this._then);

  final _MonthlyReport _self;
  final $Res Function(_MonthlyReport) _then;

/// Create a copy of MonthlyReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? totals = null,Object? expensesByCategory = null,Object? metrics = null,Object? recent = null,}) {
  return _then(_MonthlyReport(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as YearMonth,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as TransactionTotals,expensesByCategory: null == expensesByCategory ? _self._expensesByCategory : expensesByCategory // ignore: cast_nullable_to_non_nullable
as List<CategoryExpense>,metrics: null == metrics ? _self._metrics : metrics // ignore: cast_nullable_to_non_nullable
as List<MetricResult>,recent: null == recent ? _self._recent : recent // ignore: cast_nullable_to_non_nullable
as List<CategorizedTransaction>,
  ));
}

/// Create a copy of MonthlyReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$YearMonthCopyWith<$Res> get month {
  
  return $YearMonthCopyWith<$Res>(_self.month, (value) {
    return _then(_self.copyWith(month: value));
  });
}/// Create a copy of MonthlyReport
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
mixin _$MonthlyTrendPoint {

 YearMonth get month; TransactionTotals get totals;
/// Create a copy of MonthlyTrendPoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthlyTrendPointCopyWith<MonthlyTrendPoint> get copyWith => _$MonthlyTrendPointCopyWithImpl<MonthlyTrendPoint>(this as MonthlyTrendPoint, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MonthlyTrendPoint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthlyTrendPoint&&(identical(other.month, _this.month) || other.month == _this.month)&&(identical(other.totals, _this.totals) || other.totals == _this.totals));
}


@override
int get hashCode {
  final _this = this as MonthlyTrendPoint;
  return Object.hash(runtimeType,_this.month,_this.totals);
}

@override
String toString() {
  final _this = this as MonthlyTrendPoint;
  return 'MonthlyTrendPoint(month: ${_this.month}, totals: ${_this.totals})';
}


}

/// @nodoc
abstract mixin class $MonthlyTrendPointCopyWith<$Res>  {
  factory $MonthlyTrendPointCopyWith(MonthlyTrendPoint value, $Res Function(MonthlyTrendPoint) _then) = _$MonthlyTrendPointCopyWithImpl;
@useResult
$Res call({
 YearMonth month, TransactionTotals totals
});


$YearMonthCopyWith<$Res> get month;$TransactionTotalsCopyWith<$Res> get totals;

}
/// @nodoc
class _$MonthlyTrendPointCopyWithImpl<$Res>
    implements $MonthlyTrendPointCopyWith<$Res> {
  _$MonthlyTrendPointCopyWithImpl(this._self, this._then);

  final MonthlyTrendPoint _self;
  final $Res Function(MonthlyTrendPoint) _then;

/// Create a copy of MonthlyTrendPoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? month = null,Object? totals = null,}) {
  return _then(MonthlyTrendPoint(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as YearMonth,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as TransactionTotals,
  ));
}
/// Create a copy of MonthlyTrendPoint
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$YearMonthCopyWith<$Res> get month {
  
  return $YearMonthCopyWith<$Res>(_self.month, (value) {
    return _then(_self.copyWith(month: value));
  });
}/// Create a copy of MonthlyTrendPoint
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionTotalsCopyWith<$Res> get totals {
  
  return $TransactionTotalsCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}


/// Adds pattern-matching-related methods to [MonthlyTrendPoint].
extension MonthlyTrendPointPatterns on MonthlyTrendPoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthlyTrendPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthlyTrendPoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthlyTrendPoint value)  $default,){
final _that = this;
switch (_that) {
case _MonthlyTrendPoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthlyTrendPoint value)?  $default,){
final _that = this;
switch (_that) {
case _MonthlyTrendPoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( YearMonth month,  TransactionTotals totals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthlyTrendPoint() when $default != null:
return $default(_that.month,_that.totals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( YearMonth month,  TransactionTotals totals)  $default,) {final _that = this;
switch (_that) {
case _MonthlyTrendPoint():
return $default(_that.month,_that.totals);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( YearMonth month,  TransactionTotals totals)?  $default,) {final _that = this;
switch (_that) {
case _MonthlyTrendPoint() when $default != null:
return $default(_that.month,_that.totals);case _:
  return null;

}
}

}

/// @nodoc


class _MonthlyTrendPoint implements MonthlyTrendPoint {
  const _MonthlyTrendPoint({required this.month, required this.totals});
  

@override final  YearMonth month;
@override final  TransactionTotals totals;

/// Create a copy of MonthlyTrendPoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthlyTrendPointCopyWith<_MonthlyTrendPoint> get copyWith => __$MonthlyTrendPointCopyWithImpl<_MonthlyTrendPoint>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthlyTrendPoint&&(identical(other.month, month) || other.month == month)&&(identical(other.totals, totals) || other.totals == totals));
}


@override
int get hashCode {
    return Object.hash(runtimeType,month,totals);
}

@override
String toString() {
    return 'MonthlyTrendPoint(month: $month, totals: $totals)';
}


}

/// @nodoc
abstract mixin class _$MonthlyTrendPointCopyWith<$Res> implements $MonthlyTrendPointCopyWith<$Res> {
  factory _$MonthlyTrendPointCopyWith(_MonthlyTrendPoint value, $Res Function(_MonthlyTrendPoint) _then) = __$MonthlyTrendPointCopyWithImpl;
@override @useResult
$Res call({
 YearMonth month, TransactionTotals totals
});


@override $YearMonthCopyWith<$Res> get month;@override $TransactionTotalsCopyWith<$Res> get totals;

}
/// @nodoc
class __$MonthlyTrendPointCopyWithImpl<$Res>
    implements _$MonthlyTrendPointCopyWith<$Res> {
  __$MonthlyTrendPointCopyWithImpl(this._self, this._then);

  final _MonthlyTrendPoint _self;
  final $Res Function(_MonthlyTrendPoint) _then;

/// Create a copy of MonthlyTrendPoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? month = null,Object? totals = null,}) {
  return _then(_MonthlyTrendPoint(
month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as YearMonth,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as TransactionTotals,
  ));
}

/// Create a copy of MonthlyTrendPoint
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$YearMonthCopyWith<$Res> get month {
  
  return $YearMonthCopyWith<$Res>(_self.month, (value) {
    return _then(_self.copyWith(month: value));
  });
}/// Create a copy of MonthlyTrendPoint
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TransactionTotalsCopyWith<$Res> get totals {
  
  return $TransactionTotalsCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}

// dart format on
