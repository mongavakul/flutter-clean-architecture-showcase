// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DashboardStats {

 int get totalAssigned; int get completedCount; int get pendingCount; int get failedCount; int get inProgressCount; int get cancelledCount; double get completionProgress; List<Shipment> get upcomingShipments; List<ShipmentEvent> get recentActivities;
/// Create a copy of DashboardStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardStatsCopyWith<DashboardStats> get copyWith => _$DashboardStatsCopyWithImpl<DashboardStats>(this as DashboardStats, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DashboardStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardStats&&(identical(other.totalAssigned, _this.totalAssigned) || other.totalAssigned == _this.totalAssigned)&&(identical(other.completedCount, _this.completedCount) || other.completedCount == _this.completedCount)&&(identical(other.pendingCount, _this.pendingCount) || other.pendingCount == _this.pendingCount)&&(identical(other.failedCount, _this.failedCount) || other.failedCount == _this.failedCount)&&(identical(other.inProgressCount, _this.inProgressCount) || other.inProgressCount == _this.inProgressCount)&&(identical(other.cancelledCount, _this.cancelledCount) || other.cancelledCount == _this.cancelledCount)&&(identical(other.completionProgress, _this.completionProgress) || other.completionProgress == _this.completionProgress)&&const DeepCollectionEquality().equals(other.upcomingShipments, _this.upcomingShipments)&&const DeepCollectionEquality().equals(other.recentActivities, _this.recentActivities));
}


@override
int get hashCode {
  final _this = this as DashboardStats;
  return Object.hash(runtimeType,_this.totalAssigned,_this.completedCount,_this.pendingCount,_this.failedCount,_this.inProgressCount,_this.cancelledCount,_this.completionProgress,const DeepCollectionEquality().hash(_this.upcomingShipments),const DeepCollectionEquality().hash(_this.recentActivities));
}

@override
String toString() {
  final _this = this as DashboardStats;
  return 'DashboardStats(totalAssigned: ${_this.totalAssigned}, completedCount: ${_this.completedCount}, pendingCount: ${_this.pendingCount}, failedCount: ${_this.failedCount}, inProgressCount: ${_this.inProgressCount}, cancelledCount: ${_this.cancelledCount}, completionProgress: ${_this.completionProgress}, upcomingShipments: ${_this.upcomingShipments}, recentActivities: ${_this.recentActivities})';
}


}

/// @nodoc
abstract mixin class $DashboardStatsCopyWith<$Res>  {
  factory $DashboardStatsCopyWith(DashboardStats value, $Res Function(DashboardStats) _then) = _$DashboardStatsCopyWithImpl;
@useResult
$Res call({
 int totalAssigned, int completedCount, int pendingCount, int failedCount, int inProgressCount, int cancelledCount, double completionProgress, List<Shipment> upcomingShipments, List<ShipmentEvent> recentActivities
});




}
/// @nodoc
class _$DashboardStatsCopyWithImpl<$Res>
    implements $DashboardStatsCopyWith<$Res> {
  _$DashboardStatsCopyWithImpl(this._self, this._then);

  final DashboardStats _self;
  final $Res Function(DashboardStats) _then;

/// Create a copy of DashboardStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalAssigned = null,Object? completedCount = null,Object? pendingCount = null,Object? failedCount = null,Object? inProgressCount = null,Object? cancelledCount = null,Object? completionProgress = null,Object? upcomingShipments = null,Object? recentActivities = null,}) {
  return _then(DashboardStats(
totalAssigned: null == totalAssigned ? _self.totalAssigned : totalAssigned // ignore: cast_nullable_to_non_nullable
as int,completedCount: null == completedCount ? _self.completedCount : completedCount // ignore: cast_nullable_to_non_nullable
as int,pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,failedCount: null == failedCount ? _self.failedCount : failedCount // ignore: cast_nullable_to_non_nullable
as int,inProgressCount: null == inProgressCount ? _self.inProgressCount : inProgressCount // ignore: cast_nullable_to_non_nullable
as int,cancelledCount: null == cancelledCount ? _self.cancelledCount : cancelledCount // ignore: cast_nullable_to_non_nullable
as int,completionProgress: null == completionProgress ? _self.completionProgress : completionProgress // ignore: cast_nullable_to_non_nullable
as double,upcomingShipments: null == upcomingShipments ? _self.upcomingShipments : upcomingShipments // ignore: cast_nullable_to_non_nullable
as List<Shipment>,recentActivities: null == recentActivities ? _self.recentActivities : recentActivities // ignore: cast_nullable_to_non_nullable
as List<ShipmentEvent>,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardStats].
extension DashboardStatsPatterns on DashboardStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardStats value)  $default,){
final _that = this;
switch (_that) {
case _DashboardStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardStats value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalAssigned,  int completedCount,  int pendingCount,  int failedCount,  int inProgressCount,  int cancelledCount,  double completionProgress,  List<Shipment> upcomingShipments,  List<ShipmentEvent> recentActivities)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardStats() when $default != null:
return $default(_that.totalAssigned,_that.completedCount,_that.pendingCount,_that.failedCount,_that.inProgressCount,_that.cancelledCount,_that.completionProgress,_that.upcomingShipments,_that.recentActivities);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalAssigned,  int completedCount,  int pendingCount,  int failedCount,  int inProgressCount,  int cancelledCount,  double completionProgress,  List<Shipment> upcomingShipments,  List<ShipmentEvent> recentActivities)  $default,) {final _that = this;
switch (_that) {
case _DashboardStats():
return $default(_that.totalAssigned,_that.completedCount,_that.pendingCount,_that.failedCount,_that.inProgressCount,_that.cancelledCount,_that.completionProgress,_that.upcomingShipments,_that.recentActivities);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalAssigned,  int completedCount,  int pendingCount,  int failedCount,  int inProgressCount,  int cancelledCount,  double completionProgress,  List<Shipment> upcomingShipments,  List<ShipmentEvent> recentActivities)?  $default,) {final _that = this;
switch (_that) {
case _DashboardStats() when $default != null:
return $default(_that.totalAssigned,_that.completedCount,_that.pendingCount,_that.failedCount,_that.inProgressCount,_that.cancelledCount,_that.completionProgress,_that.upcomingShipments,_that.recentActivities);case _:
  return null;

}
}

}

/// @nodoc


class _DashboardStats extends DashboardStats {
  const _DashboardStats({required this.totalAssigned, required this.completedCount, required this.pendingCount, required this.failedCount, required this.inProgressCount, required this.cancelledCount, required this.completionProgress, required  List<Shipment> upcomingShipments, required  List<ShipmentEvent> recentActivities}): _upcomingShipments = upcomingShipments,_recentActivities = recentActivities,super._();
  

@override final  int totalAssigned;
@override final  int completedCount;
@override final  int pendingCount;
@override final  int failedCount;
@override final  int inProgressCount;
@override final  int cancelledCount;
@override final  double completionProgress;
 final  List<Shipment> _upcomingShipments;
@override List<Shipment> get upcomingShipments {
  if (_upcomingShipments is EqualUnmodifiableListView) return _upcomingShipments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_upcomingShipments);
}

 final  List<ShipmentEvent> _recentActivities;
@override List<ShipmentEvent> get recentActivities {
  if (_recentActivities is EqualUnmodifiableListView) return _recentActivities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recentActivities);
}


/// Create a copy of DashboardStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardStatsCopyWith<_DashboardStats> get copyWith => __$DashboardStatsCopyWithImpl<_DashboardStats>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardStats&&(identical(other.totalAssigned, totalAssigned) || other.totalAssigned == totalAssigned)&&(identical(other.completedCount, completedCount) || other.completedCount == completedCount)&&(identical(other.pendingCount, pendingCount) || other.pendingCount == pendingCount)&&(identical(other.failedCount, failedCount) || other.failedCount == failedCount)&&(identical(other.inProgressCount, inProgressCount) || other.inProgressCount == inProgressCount)&&(identical(other.cancelledCount, cancelledCount) || other.cancelledCount == cancelledCount)&&(identical(other.completionProgress, completionProgress) || other.completionProgress == completionProgress)&&const DeepCollectionEquality().equals(other.upcomingShipments, _upcomingShipments)&&const DeepCollectionEquality().equals(other.recentActivities, _recentActivities));
}


@override
int get hashCode {
    return Object.hash(runtimeType,totalAssigned,completedCount,pendingCount,failedCount,inProgressCount,cancelledCount,completionProgress,const DeepCollectionEquality().hash(_upcomingShipments),const DeepCollectionEquality().hash(_recentActivities));
}

@override
String toString() {
    return 'DashboardStats(totalAssigned: $totalAssigned, completedCount: $completedCount, pendingCount: $pendingCount, failedCount: $failedCount, inProgressCount: $inProgressCount, cancelledCount: $cancelledCount, completionProgress: $completionProgress, upcomingShipments: $upcomingShipments, recentActivities: $recentActivities)';
}


}

/// @nodoc
abstract mixin class _$DashboardStatsCopyWith<$Res> implements $DashboardStatsCopyWith<$Res> {
  factory _$DashboardStatsCopyWith(_DashboardStats value, $Res Function(_DashboardStats) _then) = __$DashboardStatsCopyWithImpl;
@override @useResult
$Res call({
 int totalAssigned, int completedCount, int pendingCount, int failedCount, int inProgressCount, int cancelledCount, double completionProgress, List<Shipment> upcomingShipments, List<ShipmentEvent> recentActivities
});




}
/// @nodoc
class __$DashboardStatsCopyWithImpl<$Res>
    implements _$DashboardStatsCopyWith<$Res> {
  __$DashboardStatsCopyWithImpl(this._self, this._then);

  final _DashboardStats _self;
  final $Res Function(_DashboardStats) _then;

/// Create a copy of DashboardStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalAssigned = null,Object? completedCount = null,Object? pendingCount = null,Object? failedCount = null,Object? inProgressCount = null,Object? cancelledCount = null,Object? completionProgress = null,Object? upcomingShipments = null,Object? recentActivities = null,}) {
  return _then(_DashboardStats(
totalAssigned: null == totalAssigned ? _self.totalAssigned : totalAssigned // ignore: cast_nullable_to_non_nullable
as int,completedCount: null == completedCount ? _self.completedCount : completedCount // ignore: cast_nullable_to_non_nullable
as int,pendingCount: null == pendingCount ? _self.pendingCount : pendingCount // ignore: cast_nullable_to_non_nullable
as int,failedCount: null == failedCount ? _self.failedCount : failedCount // ignore: cast_nullable_to_non_nullable
as int,inProgressCount: null == inProgressCount ? _self.inProgressCount : inProgressCount // ignore: cast_nullable_to_non_nullable
as int,cancelledCount: null == cancelledCount ? _self.cancelledCount : cancelledCount // ignore: cast_nullable_to_non_nullable
as int,completionProgress: null == completionProgress ? _self.completionProgress : completionProgress // ignore: cast_nullable_to_non_nullable
as double,upcomingShipments: null == upcomingShipments ? _self._upcomingShipments : upcomingShipments // ignore: cast_nullable_to_non_nullable
as List<Shipment>,recentActivities: null == recentActivities ? _self._recentActivities : recentActivities // ignore: cast_nullable_to_non_nullable
as List<ShipmentEvent>,
  ));
}


}

// dart format on
