// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tracking_route.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TrackingRoute {

 Shipment get shipment; LatLng get pickupPoint; LatLng get deliveryPoint; LatLng get driverPoint; List<LatLng> get waypoints; String get stageDescription;
/// Create a copy of TrackingRoute
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackingRouteCopyWith<TrackingRoute> get copyWith => _$TrackingRouteCopyWithImpl<TrackingRoute>(this as TrackingRoute, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TrackingRoute;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackingRoute&&(identical(other.shipment, _this.shipment) || other.shipment == _this.shipment)&&(identical(other.pickupPoint, _this.pickupPoint) || other.pickupPoint == _this.pickupPoint)&&(identical(other.deliveryPoint, _this.deliveryPoint) || other.deliveryPoint == _this.deliveryPoint)&&(identical(other.driverPoint, _this.driverPoint) || other.driverPoint == _this.driverPoint)&&const DeepCollectionEquality().equals(other.waypoints, _this.waypoints)&&(identical(other.stageDescription, _this.stageDescription) || other.stageDescription == _this.stageDescription));
}


@override
int get hashCode {
  final _this = this as TrackingRoute;
  return Object.hash(runtimeType,_this.shipment,_this.pickupPoint,_this.deliveryPoint,_this.driverPoint,const DeepCollectionEquality().hash(_this.waypoints),_this.stageDescription);
}

@override
String toString() {
  final _this = this as TrackingRoute;
  return 'TrackingRoute(shipment: ${_this.shipment}, pickupPoint: ${_this.pickupPoint}, deliveryPoint: ${_this.deliveryPoint}, driverPoint: ${_this.driverPoint}, waypoints: ${_this.waypoints}, stageDescription: ${_this.stageDescription})';
}


}

/// @nodoc
abstract mixin class $TrackingRouteCopyWith<$Res>  {
  factory $TrackingRouteCopyWith(TrackingRoute value, $Res Function(TrackingRoute) _then) = _$TrackingRouteCopyWithImpl;
@useResult
$Res call({
 Shipment shipment, LatLng pickupPoint, LatLng deliveryPoint, LatLng driverPoint, List<LatLng> waypoints, String stageDescription
});


$ShipmentCopyWith<$Res> get shipment;

}
/// @nodoc
class _$TrackingRouteCopyWithImpl<$Res>
    implements $TrackingRouteCopyWith<$Res> {
  _$TrackingRouteCopyWithImpl(this._self, this._then);

  final TrackingRoute _self;
  final $Res Function(TrackingRoute) _then;

/// Create a copy of TrackingRoute
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shipment = null,Object? pickupPoint = null,Object? deliveryPoint = null,Object? driverPoint = null,Object? waypoints = null,Object? stageDescription = null,}) {
  return _then(TrackingRoute(
shipment: null == shipment ? _self.shipment : shipment // ignore: cast_nullable_to_non_nullable
as Shipment,pickupPoint: null == pickupPoint ? _self.pickupPoint : pickupPoint // ignore: cast_nullable_to_non_nullable
as LatLng,deliveryPoint: null == deliveryPoint ? _self.deliveryPoint : deliveryPoint // ignore: cast_nullable_to_non_nullable
as LatLng,driverPoint: null == driverPoint ? _self.driverPoint : driverPoint // ignore: cast_nullable_to_non_nullable
as LatLng,waypoints: null == waypoints ? _self.waypoints : waypoints // ignore: cast_nullable_to_non_nullable
as List<LatLng>,stageDescription: null == stageDescription ? _self.stageDescription : stageDescription // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of TrackingRoute
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShipmentCopyWith<$Res> get shipment {
  
  return $ShipmentCopyWith<$Res>(_self.shipment, (value) {
    return _then(_self.copyWith(shipment: value));
  });
}
}


/// Adds pattern-matching-related methods to [TrackingRoute].
extension TrackingRoutePatterns on TrackingRoute {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackingRoute value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackingRoute() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackingRoute value)  $default,){
final _that = this;
switch (_that) {
case _TrackingRoute():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackingRoute value)?  $default,){
final _that = this;
switch (_that) {
case _TrackingRoute() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Shipment shipment,  LatLng pickupPoint,  LatLng deliveryPoint,  LatLng driverPoint,  List<LatLng> waypoints,  String stageDescription)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackingRoute() when $default != null:
return $default(_that.shipment,_that.pickupPoint,_that.deliveryPoint,_that.driverPoint,_that.waypoints,_that.stageDescription);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Shipment shipment,  LatLng pickupPoint,  LatLng deliveryPoint,  LatLng driverPoint,  List<LatLng> waypoints,  String stageDescription)  $default,) {final _that = this;
switch (_that) {
case _TrackingRoute():
return $default(_that.shipment,_that.pickupPoint,_that.deliveryPoint,_that.driverPoint,_that.waypoints,_that.stageDescription);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Shipment shipment,  LatLng pickupPoint,  LatLng deliveryPoint,  LatLng driverPoint,  List<LatLng> waypoints,  String stageDescription)?  $default,) {final _that = this;
switch (_that) {
case _TrackingRoute() when $default != null:
return $default(_that.shipment,_that.pickupPoint,_that.deliveryPoint,_that.driverPoint,_that.waypoints,_that.stageDescription);case _:
  return null;

}
}

}

/// @nodoc


class _TrackingRoute implements TrackingRoute {
  const _TrackingRoute({required this.shipment, required this.pickupPoint, required this.deliveryPoint, required this.driverPoint, required  List<LatLng> waypoints, required this.stageDescription}): _waypoints = waypoints;
  

@override final  Shipment shipment;
@override final  LatLng pickupPoint;
@override final  LatLng deliveryPoint;
@override final  LatLng driverPoint;
 final  List<LatLng> _waypoints;
@override List<LatLng> get waypoints {
  if (_waypoints is EqualUnmodifiableListView) return _waypoints;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_waypoints);
}

@override final  String stageDescription;

/// Create a copy of TrackingRoute
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackingRouteCopyWith<_TrackingRoute> get copyWith => __$TrackingRouteCopyWithImpl<_TrackingRoute>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackingRoute&&(identical(other.shipment, shipment) || other.shipment == shipment)&&(identical(other.pickupPoint, pickupPoint) || other.pickupPoint == pickupPoint)&&(identical(other.deliveryPoint, deliveryPoint) || other.deliveryPoint == deliveryPoint)&&(identical(other.driverPoint, driverPoint) || other.driverPoint == driverPoint)&&const DeepCollectionEquality().equals(other.waypoints, _waypoints)&&(identical(other.stageDescription, stageDescription) || other.stageDescription == stageDescription));
}


@override
int get hashCode {
    return Object.hash(runtimeType,shipment,pickupPoint,deliveryPoint,driverPoint,const DeepCollectionEquality().hash(_waypoints),stageDescription);
}

@override
String toString() {
    return 'TrackingRoute(shipment: $shipment, pickupPoint: $pickupPoint, deliveryPoint: $deliveryPoint, driverPoint: $driverPoint, waypoints: $waypoints, stageDescription: $stageDescription)';
}


}

/// @nodoc
abstract mixin class _$TrackingRouteCopyWith<$Res> implements $TrackingRouteCopyWith<$Res> {
  factory _$TrackingRouteCopyWith(_TrackingRoute value, $Res Function(_TrackingRoute) _then) = __$TrackingRouteCopyWithImpl;
@override @useResult
$Res call({
 Shipment shipment, LatLng pickupPoint, LatLng deliveryPoint, LatLng driverPoint, List<LatLng> waypoints, String stageDescription
});


@override $ShipmentCopyWith<$Res> get shipment;

}
/// @nodoc
class __$TrackingRouteCopyWithImpl<$Res>
    implements _$TrackingRouteCopyWith<$Res> {
  __$TrackingRouteCopyWithImpl(this._self, this._then);

  final _TrackingRoute _self;
  final $Res Function(_TrackingRoute) _then;

/// Create a copy of TrackingRoute
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shipment = null,Object? pickupPoint = null,Object? deliveryPoint = null,Object? driverPoint = null,Object? waypoints = null,Object? stageDescription = null,}) {
  return _then(_TrackingRoute(
shipment: null == shipment ? _self.shipment : shipment // ignore: cast_nullable_to_non_nullable
as Shipment,pickupPoint: null == pickupPoint ? _self.pickupPoint : pickupPoint // ignore: cast_nullable_to_non_nullable
as LatLng,deliveryPoint: null == deliveryPoint ? _self.deliveryPoint : deliveryPoint // ignore: cast_nullable_to_non_nullable
as LatLng,driverPoint: null == driverPoint ? _self.driverPoint : driverPoint // ignore: cast_nullable_to_non_nullable
as LatLng,waypoints: null == waypoints ? _self._waypoints : waypoints // ignore: cast_nullable_to_non_nullable
as List<LatLng>,stageDescription: null == stageDescription ? _self.stageDescription : stageDescription // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of TrackingRoute
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShipmentCopyWith<$Res> get shipment {
  
  return $ShipmentCopyWith<$Res>(_self.shipment, (value) {
    return _then(_self.copyWith(shipment: value));
  });
}
}

// dart format on
