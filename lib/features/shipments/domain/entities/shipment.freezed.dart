// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shipment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ShipmentLocation {

 String get address; double get latitude; double get longitude; String? get hubName;
/// Create a copy of ShipmentLocation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShipmentLocationCopyWith<ShipmentLocation> get copyWith => _$ShipmentLocationCopyWithImpl<ShipmentLocation>(this as ShipmentLocation, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ShipmentLocation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShipmentLocation&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.hubName, _this.hubName) || other.hubName == _this.hubName));
}


@override
int get hashCode {
  final _this = this as ShipmentLocation;
  return Object.hash(runtimeType,_this.address,_this.latitude,_this.longitude,_this.hubName);
}

@override
String toString() {
  final _this = this as ShipmentLocation;
  return 'ShipmentLocation(address: ${_this.address}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, hubName: ${_this.hubName})';
}


}

/// @nodoc
abstract mixin class $ShipmentLocationCopyWith<$Res>  {
  factory $ShipmentLocationCopyWith(ShipmentLocation value, $Res Function(ShipmentLocation) _then) = _$ShipmentLocationCopyWithImpl;
@useResult
$Res call({
 String address, double latitude, double longitude, String? hubName
});




}
/// @nodoc
class _$ShipmentLocationCopyWithImpl<$Res>
    implements $ShipmentLocationCopyWith<$Res> {
  _$ShipmentLocationCopyWithImpl(this._self, this._then);

  final ShipmentLocation _self;
  final $Res Function(ShipmentLocation) _then;

/// Create a copy of ShipmentLocation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? address = null,Object? latitude = null,Object? longitude = null,Object? hubName = freezed,}) {
  return _then(ShipmentLocation(
address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,hubName: freezed == hubName ? _self.hubName : hubName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShipmentLocation].
extension ShipmentLocationPatterns on ShipmentLocation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShipmentLocation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShipmentLocation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShipmentLocation value)  $default,){
final _that = this;
switch (_that) {
case _ShipmentLocation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShipmentLocation value)?  $default,){
final _that = this;
switch (_that) {
case _ShipmentLocation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String address,  double latitude,  double longitude,  String? hubName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShipmentLocation() when $default != null:
return $default(_that.address,_that.latitude,_that.longitude,_that.hubName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String address,  double latitude,  double longitude,  String? hubName)  $default,) {final _that = this;
switch (_that) {
case _ShipmentLocation():
return $default(_that.address,_that.latitude,_that.longitude,_that.hubName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String address,  double latitude,  double longitude,  String? hubName)?  $default,) {final _that = this;
switch (_that) {
case _ShipmentLocation() when $default != null:
return $default(_that.address,_that.latitude,_that.longitude,_that.hubName);case _:
  return null;

}
}

}

/// @nodoc


class _ShipmentLocation implements ShipmentLocation {
  const _ShipmentLocation({required this.address, required this.latitude, required this.longitude, this.hubName});
  

@override final  String address;
@override final  double latitude;
@override final  double longitude;
@override final  String? hubName;

/// Create a copy of ShipmentLocation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShipmentLocationCopyWith<_ShipmentLocation> get copyWith => __$ShipmentLocationCopyWithImpl<_ShipmentLocation>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShipmentLocation&&(identical(other.address, address) || other.address == address)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.hubName, hubName) || other.hubName == hubName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,address,latitude,longitude,hubName);
}

@override
String toString() {
    return 'ShipmentLocation(address: $address, latitude: $latitude, longitude: $longitude, hubName: $hubName)';
}


}

/// @nodoc
abstract mixin class _$ShipmentLocationCopyWith<$Res> implements $ShipmentLocationCopyWith<$Res> {
  factory _$ShipmentLocationCopyWith(_ShipmentLocation value, $Res Function(_ShipmentLocation) _then) = __$ShipmentLocationCopyWithImpl;
@override @useResult
$Res call({
 String address, double latitude, double longitude, String? hubName
});




}
/// @nodoc
class __$ShipmentLocationCopyWithImpl<$Res>
    implements _$ShipmentLocationCopyWith<$Res> {
  __$ShipmentLocationCopyWithImpl(this._self, this._then);

  final _ShipmentLocation _self;
  final $Res Function(_ShipmentLocation) _then;

/// Create a copy of ShipmentLocation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? address = null,Object? latitude = null,Object? longitude = null,Object? hubName = freezed,}) {
  return _then(_ShipmentLocation(
address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,hubName: freezed == hubName ? _self.hubName : hubName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$CustomerContact {

 String get id; String get name; String get phone; String get email;
/// Create a copy of CustomerContact
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerContactCopyWith<CustomerContact> get copyWith => _$CustomerContactCopyWithImpl<CustomerContact>(this as CustomerContact, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CustomerContact;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerContact&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.email, _this.email) || other.email == _this.email));
}


@override
int get hashCode {
  final _this = this as CustomerContact;
  return Object.hash(runtimeType,_this.id,_this.name,_this.phone,_this.email);
}

@override
String toString() {
  final _this = this as CustomerContact;
  return 'CustomerContact(id: ${_this.id}, name: ${_this.name}, phone: ${_this.phone}, email: ${_this.email})';
}


}

/// @nodoc
abstract mixin class $CustomerContactCopyWith<$Res>  {
  factory $CustomerContactCopyWith(CustomerContact value, $Res Function(CustomerContact) _then) = _$CustomerContactCopyWithImpl;
@useResult
$Res call({
 String id, String name, String phone, String email
});




}
/// @nodoc
class _$CustomerContactCopyWithImpl<$Res>
    implements $CustomerContactCopyWith<$Res> {
  _$CustomerContactCopyWithImpl(this._self, this._then);

  final CustomerContact _self;
  final $Res Function(CustomerContact) _then;

/// Create a copy of CustomerContact
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? phone = null,Object? email = null,}) {
  return _then(CustomerContact(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomerContact].
extension CustomerContactPatterns on CustomerContact {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerContact value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerContact() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerContact value)  $default,){
final _that = this;
switch (_that) {
case _CustomerContact():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerContact value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerContact() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String phone,  String email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerContact() when $default != null:
return $default(_that.id,_that.name,_that.phone,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String phone,  String email)  $default,) {final _that = this;
switch (_that) {
case _CustomerContact():
return $default(_that.id,_that.name,_that.phone,_that.email);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String phone,  String email)?  $default,) {final _that = this;
switch (_that) {
case _CustomerContact() when $default != null:
return $default(_that.id,_that.name,_that.phone,_that.email);case _:
  return null;

}
}

}

/// @nodoc


class _CustomerContact implements CustomerContact {
  const _CustomerContact({required this.id, required this.name, required this.phone, required this.email});
  

@override final  String id;
@override final  String name;
@override final  String phone;
@override final  String email;

/// Create a copy of CustomerContact
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerContactCopyWith<_CustomerContact> get copyWith => __$CustomerContactCopyWithImpl<_CustomerContact>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerContact&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,phone,email);
}

@override
String toString() {
    return 'CustomerContact(id: $id, name: $name, phone: $phone, email: $email)';
}


}

/// @nodoc
abstract mixin class _$CustomerContactCopyWith<$Res> implements $CustomerContactCopyWith<$Res> {
  factory _$CustomerContactCopyWith(_CustomerContact value, $Res Function(_CustomerContact) _then) = __$CustomerContactCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String phone, String email
});




}
/// @nodoc
class __$CustomerContactCopyWithImpl<$Res>
    implements _$CustomerContactCopyWith<$Res> {
  __$CustomerContactCopyWithImpl(this._self, this._then);

  final _CustomerContact _self;
  final $Res Function(_CustomerContact) _then;

/// Create a copy of CustomerContact
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? phone = null,Object? email = null,}) {
  return _then(_CustomerContact(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ShipmentEvent {

 String get id; String get shipmentId; ShipmentStatus get status; String get title; String get description; DateTime get timestamp; double? get latitude; double? get longitude;
/// Create a copy of ShipmentEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShipmentEventCopyWith<ShipmentEvent> get copyWith => _$ShipmentEventCopyWithImpl<ShipmentEvent>(this as ShipmentEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ShipmentEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShipmentEvent&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.shipmentId, _this.shipmentId) || other.shipmentId == _this.shipmentId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude));
}


@override
int get hashCode {
  final _this = this as ShipmentEvent;
  return Object.hash(runtimeType,_this.id,_this.shipmentId,_this.status,_this.title,_this.description,_this.timestamp,_this.latitude,_this.longitude);
}

@override
String toString() {
  final _this = this as ShipmentEvent;
  return 'ShipmentEvent(id: ${_this.id}, shipmentId: ${_this.shipmentId}, status: ${_this.status}, title: ${_this.title}, description: ${_this.description}, timestamp: ${_this.timestamp}, latitude: ${_this.latitude}, longitude: ${_this.longitude})';
}


}

/// @nodoc
abstract mixin class $ShipmentEventCopyWith<$Res>  {
  factory $ShipmentEventCopyWith(ShipmentEvent value, $Res Function(ShipmentEvent) _then) = _$ShipmentEventCopyWithImpl;
@useResult
$Res call({
 String id, String shipmentId, ShipmentStatus status, String title, String description, DateTime timestamp, double? latitude, double? longitude
});




}
/// @nodoc
class _$ShipmentEventCopyWithImpl<$Res>
    implements $ShipmentEventCopyWith<$Res> {
  _$ShipmentEventCopyWithImpl(this._self, this._then);

  final ShipmentEvent _self;
  final $Res Function(ShipmentEvent) _then;

/// Create a copy of ShipmentEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? shipmentId = null,Object? status = null,Object? title = null,Object? description = null,Object? timestamp = null,Object? latitude = freezed,Object? longitude = freezed,}) {
  return _then(ShipmentEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,shipmentId: null == shipmentId ? _self.shipmentId : shipmentId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ShipmentStatus,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShipmentEvent].
extension ShipmentEventPatterns on ShipmentEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShipmentEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShipmentEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShipmentEvent value)  $default,){
final _that = this;
switch (_that) {
case _ShipmentEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShipmentEvent value)?  $default,){
final _that = this;
switch (_that) {
case _ShipmentEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String shipmentId,  ShipmentStatus status,  String title,  String description,  DateTime timestamp,  double? latitude,  double? longitude)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShipmentEvent() when $default != null:
return $default(_that.id,_that.shipmentId,_that.status,_that.title,_that.description,_that.timestamp,_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String shipmentId,  ShipmentStatus status,  String title,  String description,  DateTime timestamp,  double? latitude,  double? longitude)  $default,) {final _that = this;
switch (_that) {
case _ShipmentEvent():
return $default(_that.id,_that.shipmentId,_that.status,_that.title,_that.description,_that.timestamp,_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String shipmentId,  ShipmentStatus status,  String title,  String description,  DateTime timestamp,  double? latitude,  double? longitude)?  $default,) {final _that = this;
switch (_that) {
case _ShipmentEvent() when $default != null:
return $default(_that.id,_that.shipmentId,_that.status,_that.title,_that.description,_that.timestamp,_that.latitude,_that.longitude);case _:
  return null;

}
}

}

/// @nodoc


class _ShipmentEvent implements ShipmentEvent {
  const _ShipmentEvent({required this.id, required this.shipmentId, required this.status, required this.title, required this.description, required this.timestamp, this.latitude, this.longitude});
  

@override final  String id;
@override final  String shipmentId;
@override final  ShipmentStatus status;
@override final  String title;
@override final  String description;
@override final  DateTime timestamp;
@override final  double? latitude;
@override final  double? longitude;

/// Create a copy of ShipmentEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShipmentEventCopyWith<_ShipmentEvent> get copyWith => __$ShipmentEventCopyWithImpl<_ShipmentEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShipmentEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.shipmentId, shipmentId) || other.shipmentId == shipmentId)&&(identical(other.status, status) || other.status == status)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,shipmentId,status,title,description,timestamp,latitude,longitude);
}

@override
String toString() {
    return 'ShipmentEvent(id: $id, shipmentId: $shipmentId, status: $status, title: $title, description: $description, timestamp: $timestamp, latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class _$ShipmentEventCopyWith<$Res> implements $ShipmentEventCopyWith<$Res> {
  factory _$ShipmentEventCopyWith(_ShipmentEvent value, $Res Function(_ShipmentEvent) _then) = __$ShipmentEventCopyWithImpl;
@override @useResult
$Res call({
 String id, String shipmentId, ShipmentStatus status, String title, String description, DateTime timestamp, double? latitude, double? longitude
});




}
/// @nodoc
class __$ShipmentEventCopyWithImpl<$Res>
    implements _$ShipmentEventCopyWith<$Res> {
  __$ShipmentEventCopyWithImpl(this._self, this._then);

  final _ShipmentEvent _self;
  final $Res Function(_ShipmentEvent) _then;

/// Create a copy of ShipmentEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? shipmentId = null,Object? status = null,Object? title = null,Object? description = null,Object? timestamp = null,Object? latitude = freezed,Object? longitude = freezed,}) {
  return _then(_ShipmentEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,shipmentId: null == shipmentId ? _self.shipmentId : shipmentId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ShipmentStatus,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc
mixin _$ProofOfDeliverySummary {

 String get id; String get receiverName; String get notes; DateTime get capturedAt; String? get photoPath; bool get hasSignature;
/// Create a copy of ProofOfDeliverySummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProofOfDeliverySummaryCopyWith<ProofOfDeliverySummary> get copyWith => _$ProofOfDeliverySummaryCopyWithImpl<ProofOfDeliverySummary>(this as ProofOfDeliverySummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProofOfDeliverySummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProofOfDeliverySummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.receiverName, _this.receiverName) || other.receiverName == _this.receiverName)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.capturedAt, _this.capturedAt) || other.capturedAt == _this.capturedAt)&&(identical(other.photoPath, _this.photoPath) || other.photoPath == _this.photoPath)&&(identical(other.hasSignature, _this.hasSignature) || other.hasSignature == _this.hasSignature));
}


@override
int get hashCode {
  final _this = this as ProofOfDeliverySummary;
  return Object.hash(runtimeType,_this.id,_this.receiverName,_this.notes,_this.capturedAt,_this.photoPath,_this.hasSignature);
}

@override
String toString() {
  final _this = this as ProofOfDeliverySummary;
  return 'ProofOfDeliverySummary(id: ${_this.id}, receiverName: ${_this.receiverName}, notes: ${_this.notes}, capturedAt: ${_this.capturedAt}, photoPath: ${_this.photoPath}, hasSignature: ${_this.hasSignature})';
}


}

/// @nodoc
abstract mixin class $ProofOfDeliverySummaryCopyWith<$Res>  {
  factory $ProofOfDeliverySummaryCopyWith(ProofOfDeliverySummary value, $Res Function(ProofOfDeliverySummary) _then) = _$ProofOfDeliverySummaryCopyWithImpl;
@useResult
$Res call({
 String id, String receiverName, String notes, DateTime capturedAt, String? photoPath, bool hasSignature
});




}
/// @nodoc
class _$ProofOfDeliverySummaryCopyWithImpl<$Res>
    implements $ProofOfDeliverySummaryCopyWith<$Res> {
  _$ProofOfDeliverySummaryCopyWithImpl(this._self, this._then);

  final ProofOfDeliverySummary _self;
  final $Res Function(ProofOfDeliverySummary) _then;

/// Create a copy of ProofOfDeliverySummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? receiverName = null,Object? notes = null,Object? capturedAt = null,Object? photoPath = freezed,Object? hasSignature = null,}) {
  return _then(ProofOfDeliverySummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,receiverName: null == receiverName ? _self.receiverName : receiverName // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,capturedAt: null == capturedAt ? _self.capturedAt : capturedAt // ignore: cast_nullable_to_non_nullable
as DateTime,photoPath: freezed == photoPath ? _self.photoPath : photoPath // ignore: cast_nullable_to_non_nullable
as String?,hasSignature: null == hasSignature ? _self.hasSignature : hasSignature // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ProofOfDeliverySummary].
extension ProofOfDeliverySummaryPatterns on ProofOfDeliverySummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProofOfDeliverySummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProofOfDeliverySummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProofOfDeliverySummary value)  $default,){
final _that = this;
switch (_that) {
case _ProofOfDeliverySummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProofOfDeliverySummary value)?  $default,){
final _that = this;
switch (_that) {
case _ProofOfDeliverySummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String receiverName,  String notes,  DateTime capturedAt,  String? photoPath,  bool hasSignature)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProofOfDeliverySummary() when $default != null:
return $default(_that.id,_that.receiverName,_that.notes,_that.capturedAt,_that.photoPath,_that.hasSignature);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String receiverName,  String notes,  DateTime capturedAt,  String? photoPath,  bool hasSignature)  $default,) {final _that = this;
switch (_that) {
case _ProofOfDeliverySummary():
return $default(_that.id,_that.receiverName,_that.notes,_that.capturedAt,_that.photoPath,_that.hasSignature);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String receiverName,  String notes,  DateTime capturedAt,  String? photoPath,  bool hasSignature)?  $default,) {final _that = this;
switch (_that) {
case _ProofOfDeliverySummary() when $default != null:
return $default(_that.id,_that.receiverName,_that.notes,_that.capturedAt,_that.photoPath,_that.hasSignature);case _:
  return null;

}
}

}

/// @nodoc


class _ProofOfDeliverySummary implements ProofOfDeliverySummary {
  const _ProofOfDeliverySummary({required this.id, required this.receiverName, required this.notes, required this.capturedAt, this.photoPath, this.hasSignature = false});
  

@override final  String id;
@override final  String receiverName;
@override final  String notes;
@override final  DateTime capturedAt;
@override final  String? photoPath;
@override@JsonKey() final  bool hasSignature;

/// Create a copy of ProofOfDeliverySummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProofOfDeliverySummaryCopyWith<_ProofOfDeliverySummary> get copyWith => __$ProofOfDeliverySummaryCopyWithImpl<_ProofOfDeliverySummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProofOfDeliverySummary&&(identical(other.id, id) || other.id == id)&&(identical(other.receiverName, receiverName) || other.receiverName == receiverName)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.capturedAt, capturedAt) || other.capturedAt == capturedAt)&&(identical(other.photoPath, photoPath) || other.photoPath == photoPath)&&(identical(other.hasSignature, hasSignature) || other.hasSignature == hasSignature));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,receiverName,notes,capturedAt,photoPath,hasSignature);
}

@override
String toString() {
    return 'ProofOfDeliverySummary(id: $id, receiverName: $receiverName, notes: $notes, capturedAt: $capturedAt, photoPath: $photoPath, hasSignature: $hasSignature)';
}


}

/// @nodoc
abstract mixin class _$ProofOfDeliverySummaryCopyWith<$Res> implements $ProofOfDeliverySummaryCopyWith<$Res> {
  factory _$ProofOfDeliverySummaryCopyWith(_ProofOfDeliverySummary value, $Res Function(_ProofOfDeliverySummary) _then) = __$ProofOfDeliverySummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String receiverName, String notes, DateTime capturedAt, String? photoPath, bool hasSignature
});




}
/// @nodoc
class __$ProofOfDeliverySummaryCopyWithImpl<$Res>
    implements _$ProofOfDeliverySummaryCopyWith<$Res> {
  __$ProofOfDeliverySummaryCopyWithImpl(this._self, this._then);

  final _ProofOfDeliverySummary _self;
  final $Res Function(_ProofOfDeliverySummary) _then;

/// Create a copy of ProofOfDeliverySummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? receiverName = null,Object? notes = null,Object? capturedAt = null,Object? photoPath = freezed,Object? hasSignature = null,}) {
  return _then(_ProofOfDeliverySummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,receiverName: null == receiverName ? _self.receiverName : receiverName // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,capturedAt: null == capturedAt ? _self.capturedAt : capturedAt // ignore: cast_nullable_to_non_nullable
as DateTime,photoPath: freezed == photoPath ? _self.photoPath : photoPath // ignore: cast_nullable_to_non_nullable
as String?,hasSignature: null == hasSignature ? _self.hasSignature : hasSignature // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$Shipment {

 String get id; String get referenceNumber; CustomerContact get customer; ShipmentLocation get pickup; ShipmentLocation get delivery; String get packageDescription; double get packageWeightKg; int get packageCount; String get deliveryInstructions; ShipmentPriority get priority; ShipmentStatus get status; DateTime get expectedDeliveryAt; int get estimatedDurationMinutes; double get distanceKm; DateTime get createdAt; DateTime get updatedAt; String? get failureReason; List<ShipmentEvent> get timeline; ProofOfDeliverySummary? get proofOfDelivery;
/// Create a copy of Shipment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShipmentCopyWith<Shipment> get copyWith => _$ShipmentCopyWithImpl<Shipment>(this as Shipment, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Shipment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Shipment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.referenceNumber, _this.referenceNumber) || other.referenceNumber == _this.referenceNumber)&&(identical(other.customer, _this.customer) || other.customer == _this.customer)&&(identical(other.pickup, _this.pickup) || other.pickup == _this.pickup)&&(identical(other.delivery, _this.delivery) || other.delivery == _this.delivery)&&(identical(other.packageDescription, _this.packageDescription) || other.packageDescription == _this.packageDescription)&&(identical(other.packageWeightKg, _this.packageWeightKg) || other.packageWeightKg == _this.packageWeightKg)&&(identical(other.packageCount, _this.packageCount) || other.packageCount == _this.packageCount)&&(identical(other.deliveryInstructions, _this.deliveryInstructions) || other.deliveryInstructions == _this.deliveryInstructions)&&(identical(other.priority, _this.priority) || other.priority == _this.priority)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.expectedDeliveryAt, _this.expectedDeliveryAt) || other.expectedDeliveryAt == _this.expectedDeliveryAt)&&(identical(other.estimatedDurationMinutes, _this.estimatedDurationMinutes) || other.estimatedDurationMinutes == _this.estimatedDurationMinutes)&&(identical(other.distanceKm, _this.distanceKm) || other.distanceKm == _this.distanceKm)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.failureReason, _this.failureReason) || other.failureReason == _this.failureReason)&&const DeepCollectionEquality().equals(other.timeline, _this.timeline)&&(identical(other.proofOfDelivery, _this.proofOfDelivery) || other.proofOfDelivery == _this.proofOfDelivery));
}


@override
int get hashCode {
  final _this = this as Shipment;
  return Object.hashAll([runtimeType,_this.id,_this.referenceNumber,_this.customer,_this.pickup,_this.delivery,_this.packageDescription,_this.packageWeightKg,_this.packageCount,_this.deliveryInstructions,_this.priority,_this.status,_this.expectedDeliveryAt,_this.estimatedDurationMinutes,_this.distanceKm,_this.createdAt,_this.updatedAt,_this.failureReason,const DeepCollectionEquality().hash(_this.timeline),_this.proofOfDelivery]);
}

@override
String toString() {
  final _this = this as Shipment;
  return 'Shipment(id: ${_this.id}, referenceNumber: ${_this.referenceNumber}, customer: ${_this.customer}, pickup: ${_this.pickup}, delivery: ${_this.delivery}, packageDescription: ${_this.packageDescription}, packageWeightKg: ${_this.packageWeightKg}, packageCount: ${_this.packageCount}, deliveryInstructions: ${_this.deliveryInstructions}, priority: ${_this.priority}, status: ${_this.status}, expectedDeliveryAt: ${_this.expectedDeliveryAt}, estimatedDurationMinutes: ${_this.estimatedDurationMinutes}, distanceKm: ${_this.distanceKm}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, failureReason: ${_this.failureReason}, timeline: ${_this.timeline}, proofOfDelivery: ${_this.proofOfDelivery})';
}


}

/// @nodoc
abstract mixin class $ShipmentCopyWith<$Res>  {
  factory $ShipmentCopyWith(Shipment value, $Res Function(Shipment) _then) = _$ShipmentCopyWithImpl;
@useResult
$Res call({
 String id, String referenceNumber, CustomerContact customer, ShipmentLocation pickup, ShipmentLocation delivery, String packageDescription, double packageWeightKg, int packageCount, String deliveryInstructions, ShipmentPriority priority, ShipmentStatus status, DateTime expectedDeliveryAt, int estimatedDurationMinutes, double distanceKm, DateTime createdAt, DateTime updatedAt, String? failureReason, List<ShipmentEvent> timeline, ProofOfDeliverySummary? proofOfDelivery
});


$CustomerContactCopyWith<$Res> get customer;$ShipmentLocationCopyWith<$Res> get pickup;$ShipmentLocationCopyWith<$Res> get delivery;$ProofOfDeliverySummaryCopyWith<$Res>? get proofOfDelivery;

}
/// @nodoc
class _$ShipmentCopyWithImpl<$Res>
    implements $ShipmentCopyWith<$Res> {
  _$ShipmentCopyWithImpl(this._self, this._then);

  final Shipment _self;
  final $Res Function(Shipment) _then;

/// Create a copy of Shipment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? referenceNumber = null,Object? customer = null,Object? pickup = null,Object? delivery = null,Object? packageDescription = null,Object? packageWeightKg = null,Object? packageCount = null,Object? deliveryInstructions = null,Object? priority = null,Object? status = null,Object? expectedDeliveryAt = null,Object? estimatedDurationMinutes = null,Object? distanceKm = null,Object? createdAt = null,Object? updatedAt = null,Object? failureReason = freezed,Object? timeline = null,Object? proofOfDelivery = freezed,}) {
  return _then(Shipment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,referenceNumber: null == referenceNumber ? _self.referenceNumber : referenceNumber // ignore: cast_nullable_to_non_nullable
as String,customer: null == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as CustomerContact,pickup: null == pickup ? _self.pickup : pickup // ignore: cast_nullable_to_non_nullable
as ShipmentLocation,delivery: null == delivery ? _self.delivery : delivery // ignore: cast_nullable_to_non_nullable
as ShipmentLocation,packageDescription: null == packageDescription ? _self.packageDescription : packageDescription // ignore: cast_nullable_to_non_nullable
as String,packageWeightKg: null == packageWeightKg ? _self.packageWeightKg : packageWeightKg // ignore: cast_nullable_to_non_nullable
as double,packageCount: null == packageCount ? _self.packageCount : packageCount // ignore: cast_nullable_to_non_nullable
as int,deliveryInstructions: null == deliveryInstructions ? _self.deliveryInstructions : deliveryInstructions // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as ShipmentPriority,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ShipmentStatus,expectedDeliveryAt: null == expectedDeliveryAt ? _self.expectedDeliveryAt : expectedDeliveryAt // ignore: cast_nullable_to_non_nullable
as DateTime,estimatedDurationMinutes: null == estimatedDurationMinutes ? _self.estimatedDurationMinutes : estimatedDurationMinutes // ignore: cast_nullable_to_non_nullable
as int,distanceKm: null == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,failureReason: freezed == failureReason ? _self.failureReason : failureReason // ignore: cast_nullable_to_non_nullable
as String?,timeline: null == timeline ? _self.timeline : timeline // ignore: cast_nullable_to_non_nullable
as List<ShipmentEvent>,proofOfDelivery: freezed == proofOfDelivery ? _self.proofOfDelivery : proofOfDelivery // ignore: cast_nullable_to_non_nullable
as ProofOfDeliverySummary?,
  ));
}
/// Create a copy of Shipment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomerContactCopyWith<$Res> get customer {
  
  return $CustomerContactCopyWith<$Res>(_self.customer, (value) {
    return _then(_self.copyWith(customer: value));
  });
}/// Create a copy of Shipment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShipmentLocationCopyWith<$Res> get pickup {
  
  return $ShipmentLocationCopyWith<$Res>(_self.pickup, (value) {
    return _then(_self.copyWith(pickup: value));
  });
}/// Create a copy of Shipment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShipmentLocationCopyWith<$Res> get delivery {
  
  return $ShipmentLocationCopyWith<$Res>(_self.delivery, (value) {
    return _then(_self.copyWith(delivery: value));
  });
}/// Create a copy of Shipment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProofOfDeliverySummaryCopyWith<$Res>? get proofOfDelivery {
    if (_self.proofOfDelivery == null) {
    return null;
  }

  return $ProofOfDeliverySummaryCopyWith<$Res>(_self.proofOfDelivery!, (value) {
    return _then(_self.copyWith(proofOfDelivery: value));
  });
}
}


/// Adds pattern-matching-related methods to [Shipment].
extension ShipmentPatterns on Shipment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Shipment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Shipment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Shipment value)  $default,){
final _that = this;
switch (_that) {
case _Shipment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Shipment value)?  $default,){
final _that = this;
switch (_that) {
case _Shipment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String referenceNumber,  CustomerContact customer,  ShipmentLocation pickup,  ShipmentLocation delivery,  String packageDescription,  double packageWeightKg,  int packageCount,  String deliveryInstructions,  ShipmentPriority priority,  ShipmentStatus status,  DateTime expectedDeliveryAt,  int estimatedDurationMinutes,  double distanceKm,  DateTime createdAt,  DateTime updatedAt,  String? failureReason,  List<ShipmentEvent> timeline,  ProofOfDeliverySummary? proofOfDelivery)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Shipment() when $default != null:
return $default(_that.id,_that.referenceNumber,_that.customer,_that.pickup,_that.delivery,_that.packageDescription,_that.packageWeightKg,_that.packageCount,_that.deliveryInstructions,_that.priority,_that.status,_that.expectedDeliveryAt,_that.estimatedDurationMinutes,_that.distanceKm,_that.createdAt,_that.updatedAt,_that.failureReason,_that.timeline,_that.proofOfDelivery);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String referenceNumber,  CustomerContact customer,  ShipmentLocation pickup,  ShipmentLocation delivery,  String packageDescription,  double packageWeightKg,  int packageCount,  String deliveryInstructions,  ShipmentPriority priority,  ShipmentStatus status,  DateTime expectedDeliveryAt,  int estimatedDurationMinutes,  double distanceKm,  DateTime createdAt,  DateTime updatedAt,  String? failureReason,  List<ShipmentEvent> timeline,  ProofOfDeliverySummary? proofOfDelivery)  $default,) {final _that = this;
switch (_that) {
case _Shipment():
return $default(_that.id,_that.referenceNumber,_that.customer,_that.pickup,_that.delivery,_that.packageDescription,_that.packageWeightKg,_that.packageCount,_that.deliveryInstructions,_that.priority,_that.status,_that.expectedDeliveryAt,_that.estimatedDurationMinutes,_that.distanceKm,_that.createdAt,_that.updatedAt,_that.failureReason,_that.timeline,_that.proofOfDelivery);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String referenceNumber,  CustomerContact customer,  ShipmentLocation pickup,  ShipmentLocation delivery,  String packageDescription,  double packageWeightKg,  int packageCount,  String deliveryInstructions,  ShipmentPriority priority,  ShipmentStatus status,  DateTime expectedDeliveryAt,  int estimatedDurationMinutes,  double distanceKm,  DateTime createdAt,  DateTime updatedAt,  String? failureReason,  List<ShipmentEvent> timeline,  ProofOfDeliverySummary? proofOfDelivery)?  $default,) {final _that = this;
switch (_that) {
case _Shipment() when $default != null:
return $default(_that.id,_that.referenceNumber,_that.customer,_that.pickup,_that.delivery,_that.packageDescription,_that.packageWeightKg,_that.packageCount,_that.deliveryInstructions,_that.priority,_that.status,_that.expectedDeliveryAt,_that.estimatedDurationMinutes,_that.distanceKm,_that.createdAt,_that.updatedAt,_that.failureReason,_that.timeline,_that.proofOfDelivery);case _:
  return null;

}
}

}

/// @nodoc


class _Shipment extends Shipment {
  const _Shipment({required this.id, required this.referenceNumber, required this.customer, required this.pickup, required this.delivery, required this.packageDescription, required this.packageWeightKg, required this.packageCount, required this.deliveryInstructions, required this.priority, required this.status, required this.expectedDeliveryAt, required this.estimatedDurationMinutes, required this.distanceKm, required this.createdAt, required this.updatedAt, this.failureReason,  List<ShipmentEvent> timeline = const <ShipmentEvent>[], this.proofOfDelivery}): _timeline = timeline,super._();
  

@override final  String id;
@override final  String referenceNumber;
@override final  CustomerContact customer;
@override final  ShipmentLocation pickup;
@override final  ShipmentLocation delivery;
@override final  String packageDescription;
@override final  double packageWeightKg;
@override final  int packageCount;
@override final  String deliveryInstructions;
@override final  ShipmentPriority priority;
@override final  ShipmentStatus status;
@override final  DateTime expectedDeliveryAt;
@override final  int estimatedDurationMinutes;
@override final  double distanceKm;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  String? failureReason;
 final  List<ShipmentEvent> _timeline;
@override@JsonKey() List<ShipmentEvent> get timeline {
  if (_timeline is EqualUnmodifiableListView) return _timeline;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_timeline);
}

@override final  ProofOfDeliverySummary? proofOfDelivery;

/// Create a copy of Shipment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShipmentCopyWith<_Shipment> get copyWith => __$ShipmentCopyWithImpl<_Shipment>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Shipment&&(identical(other.id, id) || other.id == id)&&(identical(other.referenceNumber, referenceNumber) || other.referenceNumber == referenceNumber)&&(identical(other.customer, customer) || other.customer == customer)&&(identical(other.pickup, pickup) || other.pickup == pickup)&&(identical(other.delivery, delivery) || other.delivery == delivery)&&(identical(other.packageDescription, packageDescription) || other.packageDescription == packageDescription)&&(identical(other.packageWeightKg, packageWeightKg) || other.packageWeightKg == packageWeightKg)&&(identical(other.packageCount, packageCount) || other.packageCount == packageCount)&&(identical(other.deliveryInstructions, deliveryInstructions) || other.deliveryInstructions == deliveryInstructions)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.status, status) || other.status == status)&&(identical(other.expectedDeliveryAt, expectedDeliveryAt) || other.expectedDeliveryAt == expectedDeliveryAt)&&(identical(other.estimatedDurationMinutes, estimatedDurationMinutes) || other.estimatedDurationMinutes == estimatedDurationMinutes)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.failureReason, failureReason) || other.failureReason == failureReason)&&const DeepCollectionEquality().equals(other.timeline, _timeline)&&(identical(other.proofOfDelivery, proofOfDelivery) || other.proofOfDelivery == proofOfDelivery));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,id,referenceNumber,customer,pickup,delivery,packageDescription,packageWeightKg,packageCount,deliveryInstructions,priority,status,expectedDeliveryAt,estimatedDurationMinutes,distanceKm,createdAt,updatedAt,failureReason,const DeepCollectionEquality().hash(_timeline),proofOfDelivery]);
}

@override
String toString() {
    return 'Shipment(id: $id, referenceNumber: $referenceNumber, customer: $customer, pickup: $pickup, delivery: $delivery, packageDescription: $packageDescription, packageWeightKg: $packageWeightKg, packageCount: $packageCount, deliveryInstructions: $deliveryInstructions, priority: $priority, status: $status, expectedDeliveryAt: $expectedDeliveryAt, estimatedDurationMinutes: $estimatedDurationMinutes, distanceKm: $distanceKm, createdAt: $createdAt, updatedAt: $updatedAt, failureReason: $failureReason, timeline: $timeline, proofOfDelivery: $proofOfDelivery)';
}


}

/// @nodoc
abstract mixin class _$ShipmentCopyWith<$Res> implements $ShipmentCopyWith<$Res> {
  factory _$ShipmentCopyWith(_Shipment value, $Res Function(_Shipment) _then) = __$ShipmentCopyWithImpl;
@override @useResult
$Res call({
 String id, String referenceNumber, CustomerContact customer, ShipmentLocation pickup, ShipmentLocation delivery, String packageDescription, double packageWeightKg, int packageCount, String deliveryInstructions, ShipmentPriority priority, ShipmentStatus status, DateTime expectedDeliveryAt, int estimatedDurationMinutes, double distanceKm, DateTime createdAt, DateTime updatedAt, String? failureReason, List<ShipmentEvent> timeline, ProofOfDeliverySummary? proofOfDelivery
});


@override $CustomerContactCopyWith<$Res> get customer;@override $ShipmentLocationCopyWith<$Res> get pickup;@override $ShipmentLocationCopyWith<$Res> get delivery;@override $ProofOfDeliverySummaryCopyWith<$Res>? get proofOfDelivery;

}
/// @nodoc
class __$ShipmentCopyWithImpl<$Res>
    implements _$ShipmentCopyWith<$Res> {
  __$ShipmentCopyWithImpl(this._self, this._then);

  final _Shipment _self;
  final $Res Function(_Shipment) _then;

/// Create a copy of Shipment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? referenceNumber = null,Object? customer = null,Object? pickup = null,Object? delivery = null,Object? packageDescription = null,Object? packageWeightKg = null,Object? packageCount = null,Object? deliveryInstructions = null,Object? priority = null,Object? status = null,Object? expectedDeliveryAt = null,Object? estimatedDurationMinutes = null,Object? distanceKm = null,Object? createdAt = null,Object? updatedAt = null,Object? failureReason = freezed,Object? timeline = null,Object? proofOfDelivery = freezed,}) {
  return _then(_Shipment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,referenceNumber: null == referenceNumber ? _self.referenceNumber : referenceNumber // ignore: cast_nullable_to_non_nullable
as String,customer: null == customer ? _self.customer : customer // ignore: cast_nullable_to_non_nullable
as CustomerContact,pickup: null == pickup ? _self.pickup : pickup // ignore: cast_nullable_to_non_nullable
as ShipmentLocation,delivery: null == delivery ? _self.delivery : delivery // ignore: cast_nullable_to_non_nullable
as ShipmentLocation,packageDescription: null == packageDescription ? _self.packageDescription : packageDescription // ignore: cast_nullable_to_non_nullable
as String,packageWeightKg: null == packageWeightKg ? _self.packageWeightKg : packageWeightKg // ignore: cast_nullable_to_non_nullable
as double,packageCount: null == packageCount ? _self.packageCount : packageCount // ignore: cast_nullable_to_non_nullable
as int,deliveryInstructions: null == deliveryInstructions ? _self.deliveryInstructions : deliveryInstructions // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as ShipmentPriority,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ShipmentStatus,expectedDeliveryAt: null == expectedDeliveryAt ? _self.expectedDeliveryAt : expectedDeliveryAt // ignore: cast_nullable_to_non_nullable
as DateTime,estimatedDurationMinutes: null == estimatedDurationMinutes ? _self.estimatedDurationMinutes : estimatedDurationMinutes // ignore: cast_nullable_to_non_nullable
as int,distanceKm: null == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,failureReason: freezed == failureReason ? _self.failureReason : failureReason // ignore: cast_nullable_to_non_nullable
as String?,timeline: null == timeline ? _self._timeline : timeline // ignore: cast_nullable_to_non_nullable
as List<ShipmentEvent>,proofOfDelivery: freezed == proofOfDelivery ? _self.proofOfDelivery : proofOfDelivery // ignore: cast_nullable_to_non_nullable
as ProofOfDeliverySummary?,
  ));
}

/// Create a copy of Shipment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CustomerContactCopyWith<$Res> get customer {
  
  return $CustomerContactCopyWith<$Res>(_self.customer, (value) {
    return _then(_self.copyWith(customer: value));
  });
}/// Create a copy of Shipment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShipmentLocationCopyWith<$Res> get pickup {
  
  return $ShipmentLocationCopyWith<$Res>(_self.pickup, (value) {
    return _then(_self.copyWith(pickup: value));
  });
}/// Create a copy of Shipment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ShipmentLocationCopyWith<$Res> get delivery {
  
  return $ShipmentLocationCopyWith<$Res>(_self.delivery, (value) {
    return _then(_self.copyWith(delivery: value));
  });
}/// Create a copy of Shipment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProofOfDeliverySummaryCopyWith<$Res>? get proofOfDelivery {
    if (_self.proofOfDelivery == null) {
    return null;
  }

  return $ProofOfDeliverySummaryCopyWith<$Res>(_self.proofOfDelivery!, (value) {
    return _then(_self.copyWith(proofOfDelivery: value));
  });
}
}

// dart format on
