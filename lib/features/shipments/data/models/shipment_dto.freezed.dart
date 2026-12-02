// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shipment_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ShipmentDto {

 String get id; String get referenceNumber; String get customerId; String get customerName; String get customerPhone; String get customerEmail; String get pickupHubName; String get pickupAddress; double get pickupLat; double get pickupLng; String get deliveryAddress; double get deliveryLat; double get deliveryLng; String get packageDescription; double get packageWeightKg; int get packageCount; String get deliveryInstructions; String get priority; String get status; DateTime get expectedDeliveryAt; int get estimatedDurationMinutes; double get distanceKm; DateTime get createdAt; DateTime get updatedAt; String? get failureReason;
/// Create a copy of ShipmentDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShipmentDtoCopyWith<ShipmentDto> get copyWith => _$ShipmentDtoCopyWithImpl<ShipmentDto>(this as ShipmentDto, _$identity);

  /// Serializes this ShipmentDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShipmentDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShipmentDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.referenceNumber, _this.referenceNumber) || other.referenceNumber == _this.referenceNumber)&&(identical(other.customerId, _this.customerId) || other.customerId == _this.customerId)&&(identical(other.customerName, _this.customerName) || other.customerName == _this.customerName)&&(identical(other.customerPhone, _this.customerPhone) || other.customerPhone == _this.customerPhone)&&(identical(other.customerEmail, _this.customerEmail) || other.customerEmail == _this.customerEmail)&&(identical(other.pickupHubName, _this.pickupHubName) || other.pickupHubName == _this.pickupHubName)&&(identical(other.pickupAddress, _this.pickupAddress) || other.pickupAddress == _this.pickupAddress)&&(identical(other.pickupLat, _this.pickupLat) || other.pickupLat == _this.pickupLat)&&(identical(other.pickupLng, _this.pickupLng) || other.pickupLng == _this.pickupLng)&&(identical(other.deliveryAddress, _this.deliveryAddress) || other.deliveryAddress == _this.deliveryAddress)&&(identical(other.deliveryLat, _this.deliveryLat) || other.deliveryLat == _this.deliveryLat)&&(identical(other.deliveryLng, _this.deliveryLng) || other.deliveryLng == _this.deliveryLng)&&(identical(other.packageDescription, _this.packageDescription) || other.packageDescription == _this.packageDescription)&&(identical(other.packageWeightKg, _this.packageWeightKg) || other.packageWeightKg == _this.packageWeightKg)&&(identical(other.packageCount, _this.packageCount) || other.packageCount == _this.packageCount)&&(identical(other.deliveryInstructions, _this.deliveryInstructions) || other.deliveryInstructions == _this.deliveryInstructions)&&(identical(other.priority, _this.priority) || other.priority == _this.priority)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.expectedDeliveryAt, _this.expectedDeliveryAt) || other.expectedDeliveryAt == _this.expectedDeliveryAt)&&(identical(other.estimatedDurationMinutes, _this.estimatedDurationMinutes) || other.estimatedDurationMinutes == _this.estimatedDurationMinutes)&&(identical(other.distanceKm, _this.distanceKm) || other.distanceKm == _this.distanceKm)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.failureReason, _this.failureReason) || other.failureReason == _this.failureReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShipmentDto;
  return Object.hashAll([runtimeType,_this.id,_this.referenceNumber,_this.customerId,_this.customerName,_this.customerPhone,_this.customerEmail,_this.pickupHubName,_this.pickupAddress,_this.pickupLat,_this.pickupLng,_this.deliveryAddress,_this.deliveryLat,_this.deliveryLng,_this.packageDescription,_this.packageWeightKg,_this.packageCount,_this.deliveryInstructions,_this.priority,_this.status,_this.expectedDeliveryAt,_this.estimatedDurationMinutes,_this.distanceKm,_this.createdAt,_this.updatedAt,_this.failureReason]);
}

@override
String toString() {
  final _this = this as ShipmentDto;
  return 'ShipmentDto(id: ${_this.id}, referenceNumber: ${_this.referenceNumber}, customerId: ${_this.customerId}, customerName: ${_this.customerName}, customerPhone: ${_this.customerPhone}, customerEmail: ${_this.customerEmail}, pickupHubName: ${_this.pickupHubName}, pickupAddress: ${_this.pickupAddress}, pickupLat: ${_this.pickupLat}, pickupLng: ${_this.pickupLng}, deliveryAddress: ${_this.deliveryAddress}, deliveryLat: ${_this.deliveryLat}, deliveryLng: ${_this.deliveryLng}, packageDescription: ${_this.packageDescription}, packageWeightKg: ${_this.packageWeightKg}, packageCount: ${_this.packageCount}, deliveryInstructions: ${_this.deliveryInstructions}, priority: ${_this.priority}, status: ${_this.status}, expectedDeliveryAt: ${_this.expectedDeliveryAt}, estimatedDurationMinutes: ${_this.estimatedDurationMinutes}, distanceKm: ${_this.distanceKm}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, failureReason: ${_this.failureReason})';
}


}

/// @nodoc
abstract mixin class $ShipmentDtoCopyWith<$Res>  {
  factory $ShipmentDtoCopyWith(ShipmentDto value, $Res Function(ShipmentDto) _then) = _$ShipmentDtoCopyWithImpl;
@useResult
$Res call({
 String id, String referenceNumber, String customerId, String customerName, String customerPhone, String customerEmail, String pickupHubName, String pickupAddress, double pickupLat, double pickupLng, String deliveryAddress, double deliveryLat, double deliveryLng, String packageDescription, double packageWeightKg, int packageCount, String deliveryInstructions, String priority, String status, DateTime expectedDeliveryAt, int estimatedDurationMinutes, double distanceKm, DateTime createdAt, DateTime updatedAt, String? failureReason
});




}
/// @nodoc
class _$ShipmentDtoCopyWithImpl<$Res>
    implements $ShipmentDtoCopyWith<$Res> {
  _$ShipmentDtoCopyWithImpl(this._self, this._then);

  final ShipmentDto _self;
  final $Res Function(ShipmentDto) _then;

/// Create a copy of ShipmentDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? referenceNumber = null,Object? customerId = null,Object? customerName = null,Object? customerPhone = null,Object? customerEmail = null,Object? pickupHubName = null,Object? pickupAddress = null,Object? pickupLat = null,Object? pickupLng = null,Object? deliveryAddress = null,Object? deliveryLat = null,Object? deliveryLng = null,Object? packageDescription = null,Object? packageWeightKg = null,Object? packageCount = null,Object? deliveryInstructions = null,Object? priority = null,Object? status = null,Object? expectedDeliveryAt = null,Object? estimatedDurationMinutes = null,Object? distanceKm = null,Object? createdAt = null,Object? updatedAt = null,Object? failureReason = freezed,}) {
  return _then(ShipmentDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,referenceNumber: null == referenceNumber ? _self.referenceNumber : referenceNumber // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,customerPhone: null == customerPhone ? _self.customerPhone : customerPhone // ignore: cast_nullable_to_non_nullable
as String,customerEmail: null == customerEmail ? _self.customerEmail : customerEmail // ignore: cast_nullable_to_non_nullable
as String,pickupHubName: null == pickupHubName ? _self.pickupHubName : pickupHubName // ignore: cast_nullable_to_non_nullable
as String,pickupAddress: null == pickupAddress ? _self.pickupAddress : pickupAddress // ignore: cast_nullable_to_non_nullable
as String,pickupLat: null == pickupLat ? _self.pickupLat : pickupLat // ignore: cast_nullable_to_non_nullable
as double,pickupLng: null == pickupLng ? _self.pickupLng : pickupLng // ignore: cast_nullable_to_non_nullable
as double,deliveryAddress: null == deliveryAddress ? _self.deliveryAddress : deliveryAddress // ignore: cast_nullable_to_non_nullable
as String,deliveryLat: null == deliveryLat ? _self.deliveryLat : deliveryLat // ignore: cast_nullable_to_non_nullable
as double,deliveryLng: null == deliveryLng ? _self.deliveryLng : deliveryLng // ignore: cast_nullable_to_non_nullable
as double,packageDescription: null == packageDescription ? _self.packageDescription : packageDescription // ignore: cast_nullable_to_non_nullable
as String,packageWeightKg: null == packageWeightKg ? _self.packageWeightKg : packageWeightKg // ignore: cast_nullable_to_non_nullable
as double,packageCount: null == packageCount ? _self.packageCount : packageCount // ignore: cast_nullable_to_non_nullable
as int,deliveryInstructions: null == deliveryInstructions ? _self.deliveryInstructions : deliveryInstructions // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,expectedDeliveryAt: null == expectedDeliveryAt ? _self.expectedDeliveryAt : expectedDeliveryAt // ignore: cast_nullable_to_non_nullable
as DateTime,estimatedDurationMinutes: null == estimatedDurationMinutes ? _self.estimatedDurationMinutes : estimatedDurationMinutes // ignore: cast_nullable_to_non_nullable
as int,distanceKm: null == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,failureReason: freezed == failureReason ? _self.failureReason : failureReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShipmentDto].
extension ShipmentDtoPatterns on ShipmentDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShipmentDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShipmentDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShipmentDto value)  $default,){
final _that = this;
switch (_that) {
case _ShipmentDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShipmentDto value)?  $default,){
final _that = this;
switch (_that) {
case _ShipmentDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String referenceNumber,  String customerId,  String customerName,  String customerPhone,  String customerEmail,  String pickupHubName,  String pickupAddress,  double pickupLat,  double pickupLng,  String deliveryAddress,  double deliveryLat,  double deliveryLng,  String packageDescription,  double packageWeightKg,  int packageCount,  String deliveryInstructions,  String priority,  String status,  DateTime expectedDeliveryAt,  int estimatedDurationMinutes,  double distanceKm,  DateTime createdAt,  DateTime updatedAt,  String? failureReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShipmentDto() when $default != null:
return $default(_that.id,_that.referenceNumber,_that.customerId,_that.customerName,_that.customerPhone,_that.customerEmail,_that.pickupHubName,_that.pickupAddress,_that.pickupLat,_that.pickupLng,_that.deliveryAddress,_that.deliveryLat,_that.deliveryLng,_that.packageDescription,_that.packageWeightKg,_that.packageCount,_that.deliveryInstructions,_that.priority,_that.status,_that.expectedDeliveryAt,_that.estimatedDurationMinutes,_that.distanceKm,_that.createdAt,_that.updatedAt,_that.failureReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String referenceNumber,  String customerId,  String customerName,  String customerPhone,  String customerEmail,  String pickupHubName,  String pickupAddress,  double pickupLat,  double pickupLng,  String deliveryAddress,  double deliveryLat,  double deliveryLng,  String packageDescription,  double packageWeightKg,  int packageCount,  String deliveryInstructions,  String priority,  String status,  DateTime expectedDeliveryAt,  int estimatedDurationMinutes,  double distanceKm,  DateTime createdAt,  DateTime updatedAt,  String? failureReason)  $default,) {final _that = this;
switch (_that) {
case _ShipmentDto():
return $default(_that.id,_that.referenceNumber,_that.customerId,_that.customerName,_that.customerPhone,_that.customerEmail,_that.pickupHubName,_that.pickupAddress,_that.pickupLat,_that.pickupLng,_that.deliveryAddress,_that.deliveryLat,_that.deliveryLng,_that.packageDescription,_that.packageWeightKg,_that.packageCount,_that.deliveryInstructions,_that.priority,_that.status,_that.expectedDeliveryAt,_that.estimatedDurationMinutes,_that.distanceKm,_that.createdAt,_that.updatedAt,_that.failureReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String referenceNumber,  String customerId,  String customerName,  String customerPhone,  String customerEmail,  String pickupHubName,  String pickupAddress,  double pickupLat,  double pickupLng,  String deliveryAddress,  double deliveryLat,  double deliveryLng,  String packageDescription,  double packageWeightKg,  int packageCount,  String deliveryInstructions,  String priority,  String status,  DateTime expectedDeliveryAt,  int estimatedDurationMinutes,  double distanceKm,  DateTime createdAt,  DateTime updatedAt,  String? failureReason)?  $default,) {final _that = this;
switch (_that) {
case _ShipmentDto() when $default != null:
return $default(_that.id,_that.referenceNumber,_that.customerId,_that.customerName,_that.customerPhone,_that.customerEmail,_that.pickupHubName,_that.pickupAddress,_that.pickupLat,_that.pickupLng,_that.deliveryAddress,_that.deliveryLat,_that.deliveryLng,_that.packageDescription,_that.packageWeightKg,_that.packageCount,_that.deliveryInstructions,_that.priority,_that.status,_that.expectedDeliveryAt,_that.estimatedDurationMinutes,_that.distanceKm,_that.createdAt,_that.updatedAt,_that.failureReason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShipmentDto extends ShipmentDto {
  const _ShipmentDto({required this.id, required this.referenceNumber, required this.customerId, required this.customerName, required this.customerPhone, required this.customerEmail, required this.pickupHubName, required this.pickupAddress, required this.pickupLat, required this.pickupLng, required this.deliveryAddress, required this.deliveryLat, required this.deliveryLng, required this.packageDescription, required this.packageWeightKg, required this.packageCount, required this.deliveryInstructions, required this.priority, required this.status, required this.expectedDeliveryAt, required this.estimatedDurationMinutes, required this.distanceKm, required this.createdAt, required this.updatedAt, this.failureReason}): super._();
  factory _ShipmentDto.fromJson(Map<String, dynamic> json) => _$ShipmentDtoFromJson(json);

@override final  String id;
@override final  String referenceNumber;
@override final  String customerId;
@override final  String customerName;
@override final  String customerPhone;
@override final  String customerEmail;
@override final  String pickupHubName;
@override final  String pickupAddress;
@override final  double pickupLat;
@override final  double pickupLng;
@override final  String deliveryAddress;
@override final  double deliveryLat;
@override final  double deliveryLng;
@override final  String packageDescription;
@override final  double packageWeightKg;
@override final  int packageCount;
@override final  String deliveryInstructions;
@override final  String priority;
@override final  String status;
@override final  DateTime expectedDeliveryAt;
@override final  int estimatedDurationMinutes;
@override final  double distanceKm;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  String? failureReason;

/// Create a copy of ShipmentDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShipmentDtoCopyWith<_ShipmentDto> get copyWith => __$ShipmentDtoCopyWithImpl<_ShipmentDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShipmentDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShipmentDto&&(identical(other.id, id) || other.id == id)&&(identical(other.referenceNumber, referenceNumber) || other.referenceNumber == referenceNumber)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.customerPhone, customerPhone) || other.customerPhone == customerPhone)&&(identical(other.customerEmail, customerEmail) || other.customerEmail == customerEmail)&&(identical(other.pickupHubName, pickupHubName) || other.pickupHubName == pickupHubName)&&(identical(other.pickupAddress, pickupAddress) || other.pickupAddress == pickupAddress)&&(identical(other.pickupLat, pickupLat) || other.pickupLat == pickupLat)&&(identical(other.pickupLng, pickupLng) || other.pickupLng == pickupLng)&&(identical(other.deliveryAddress, deliveryAddress) || other.deliveryAddress == deliveryAddress)&&(identical(other.deliveryLat, deliveryLat) || other.deliveryLat == deliveryLat)&&(identical(other.deliveryLng, deliveryLng) || other.deliveryLng == deliveryLng)&&(identical(other.packageDescription, packageDescription) || other.packageDescription == packageDescription)&&(identical(other.packageWeightKg, packageWeightKg) || other.packageWeightKg == packageWeightKg)&&(identical(other.packageCount, packageCount) || other.packageCount == packageCount)&&(identical(other.deliveryInstructions, deliveryInstructions) || other.deliveryInstructions == deliveryInstructions)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.status, status) || other.status == status)&&(identical(other.expectedDeliveryAt, expectedDeliveryAt) || other.expectedDeliveryAt == expectedDeliveryAt)&&(identical(other.estimatedDurationMinutes, estimatedDurationMinutes) || other.estimatedDurationMinutes == estimatedDurationMinutes)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.failureReason, failureReason) || other.failureReason == failureReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,referenceNumber,customerId,customerName,customerPhone,customerEmail,pickupHubName,pickupAddress,pickupLat,pickupLng,deliveryAddress,deliveryLat,deliveryLng,packageDescription,packageWeightKg,packageCount,deliveryInstructions,priority,status,expectedDeliveryAt,estimatedDurationMinutes,distanceKm,createdAt,updatedAt,failureReason]);
}

@override
String toString() {
    return 'ShipmentDto(id: $id, referenceNumber: $referenceNumber, customerId: $customerId, customerName: $customerName, customerPhone: $customerPhone, customerEmail: $customerEmail, pickupHubName: $pickupHubName, pickupAddress: $pickupAddress, pickupLat: $pickupLat, pickupLng: $pickupLng, deliveryAddress: $deliveryAddress, deliveryLat: $deliveryLat, deliveryLng: $deliveryLng, packageDescription: $packageDescription, packageWeightKg: $packageWeightKg, packageCount: $packageCount, deliveryInstructions: $deliveryInstructions, priority: $priority, status: $status, expectedDeliveryAt: $expectedDeliveryAt, estimatedDurationMinutes: $estimatedDurationMinutes, distanceKm: $distanceKm, createdAt: $createdAt, updatedAt: $updatedAt, failureReason: $failureReason)';
}


}

/// @nodoc
abstract mixin class _$ShipmentDtoCopyWith<$Res> implements $ShipmentDtoCopyWith<$Res> {
  factory _$ShipmentDtoCopyWith(_ShipmentDto value, $Res Function(_ShipmentDto) _then) = __$ShipmentDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String referenceNumber, String customerId, String customerName, String customerPhone, String customerEmail, String pickupHubName, String pickupAddress, double pickupLat, double pickupLng, String deliveryAddress, double deliveryLat, double deliveryLng, String packageDescription, double packageWeightKg, int packageCount, String deliveryInstructions, String priority, String status, DateTime expectedDeliveryAt, int estimatedDurationMinutes, double distanceKm, DateTime createdAt, DateTime updatedAt, String? failureReason
});




}
/// @nodoc
class __$ShipmentDtoCopyWithImpl<$Res>
    implements _$ShipmentDtoCopyWith<$Res> {
  __$ShipmentDtoCopyWithImpl(this._self, this._then);

  final _ShipmentDto _self;
  final $Res Function(_ShipmentDto) _then;

/// Create a copy of ShipmentDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? referenceNumber = null,Object? customerId = null,Object? customerName = null,Object? customerPhone = null,Object? customerEmail = null,Object? pickupHubName = null,Object? pickupAddress = null,Object? pickupLat = null,Object? pickupLng = null,Object? deliveryAddress = null,Object? deliveryLat = null,Object? deliveryLng = null,Object? packageDescription = null,Object? packageWeightKg = null,Object? packageCount = null,Object? deliveryInstructions = null,Object? priority = null,Object? status = null,Object? expectedDeliveryAt = null,Object? estimatedDurationMinutes = null,Object? distanceKm = null,Object? createdAt = null,Object? updatedAt = null,Object? failureReason = freezed,}) {
  return _then(_ShipmentDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,referenceNumber: null == referenceNumber ? _self.referenceNumber : referenceNumber // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,customerPhone: null == customerPhone ? _self.customerPhone : customerPhone // ignore: cast_nullable_to_non_nullable
as String,customerEmail: null == customerEmail ? _self.customerEmail : customerEmail // ignore: cast_nullable_to_non_nullable
as String,pickupHubName: null == pickupHubName ? _self.pickupHubName : pickupHubName // ignore: cast_nullable_to_non_nullable
as String,pickupAddress: null == pickupAddress ? _self.pickupAddress : pickupAddress // ignore: cast_nullable_to_non_nullable
as String,pickupLat: null == pickupLat ? _self.pickupLat : pickupLat // ignore: cast_nullable_to_non_nullable
as double,pickupLng: null == pickupLng ? _self.pickupLng : pickupLng // ignore: cast_nullable_to_non_nullable
as double,deliveryAddress: null == deliveryAddress ? _self.deliveryAddress : deliveryAddress // ignore: cast_nullable_to_non_nullable
as String,deliveryLat: null == deliveryLat ? _self.deliveryLat : deliveryLat // ignore: cast_nullable_to_non_nullable
as double,deliveryLng: null == deliveryLng ? _self.deliveryLng : deliveryLng // ignore: cast_nullable_to_non_nullable
as double,packageDescription: null == packageDescription ? _self.packageDescription : packageDescription // ignore: cast_nullable_to_non_nullable
as String,packageWeightKg: null == packageWeightKg ? _self.packageWeightKg : packageWeightKg // ignore: cast_nullable_to_non_nullable
as double,packageCount: null == packageCount ? _self.packageCount : packageCount // ignore: cast_nullable_to_non_nullable
as int,deliveryInstructions: null == deliveryInstructions ? _self.deliveryInstructions : deliveryInstructions // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,expectedDeliveryAt: null == expectedDeliveryAt ? _self.expectedDeliveryAt : expectedDeliveryAt // ignore: cast_nullable_to_non_nullable
as DateTime,estimatedDurationMinutes: null == estimatedDurationMinutes ? _self.estimatedDurationMinutes : estimatedDurationMinutes // ignore: cast_nullable_to_non_nullable
as int,distanceKm: null == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,failureReason: freezed == failureReason ? _self.failureReason : failureReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
