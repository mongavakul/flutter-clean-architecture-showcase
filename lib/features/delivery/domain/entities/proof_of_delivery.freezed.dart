// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'proof_of_delivery.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SignaturePoint {

 double get x; double get y;
/// Create a copy of SignaturePoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignaturePointCopyWith<SignaturePoint> get copyWith => _$SignaturePointCopyWithImpl<SignaturePoint>(this as SignaturePoint, _$identity);

  /// Serializes this SignaturePoint to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SignaturePoint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignaturePoint&&(identical(other.x, _this.x) || other.x == _this.x)&&(identical(other.y, _this.y) || other.y == _this.y));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SignaturePoint;
  return Object.hash(runtimeType,_this.x,_this.y);
}

@override
String toString() {
  final _this = this as SignaturePoint;
  return 'SignaturePoint(x: ${_this.x}, y: ${_this.y})';
}


}

/// @nodoc
abstract mixin class $SignaturePointCopyWith<$Res>  {
  factory $SignaturePointCopyWith(SignaturePoint value, $Res Function(SignaturePoint) _then) = _$SignaturePointCopyWithImpl;
@useResult
$Res call({
 double x, double y
});




}
/// @nodoc
class _$SignaturePointCopyWithImpl<$Res>
    implements $SignaturePointCopyWith<$Res> {
  _$SignaturePointCopyWithImpl(this._self, this._then);

  final SignaturePoint _self;
  final $Res Function(SignaturePoint) _then;

/// Create a copy of SignaturePoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? x = null,Object? y = null,}) {
  return _then(SignaturePoint(
x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as double,y: null == y ? _self.y : y // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [SignaturePoint].
extension SignaturePointPatterns on SignaturePoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignaturePoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignaturePoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignaturePoint value)  $default,){
final _that = this;
switch (_that) {
case _SignaturePoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignaturePoint value)?  $default,){
final _that = this;
switch (_that) {
case _SignaturePoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double x,  double y)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignaturePoint() when $default != null:
return $default(_that.x,_that.y);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double x,  double y)  $default,) {final _that = this;
switch (_that) {
case _SignaturePoint():
return $default(_that.x,_that.y);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double x,  double y)?  $default,) {final _that = this;
switch (_that) {
case _SignaturePoint() when $default != null:
return $default(_that.x,_that.y);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SignaturePoint implements SignaturePoint {
  const _SignaturePoint({required this.x, required this.y});
  factory _SignaturePoint.fromJson(Map<String, dynamic> json) => _$SignaturePointFromJson(json);

@override final  double x;
@override final  double y;

/// Create a copy of SignaturePoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignaturePointCopyWith<_SignaturePoint> get copyWith => __$SignaturePointCopyWithImpl<_SignaturePoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SignaturePointToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignaturePoint&&(identical(other.x, x) || other.x == x)&&(identical(other.y, y) || other.y == y));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,x,y);
}

@override
String toString() {
    return 'SignaturePoint(x: $x, y: $y)';
}


}

/// @nodoc
abstract mixin class _$SignaturePointCopyWith<$Res> implements $SignaturePointCopyWith<$Res> {
  factory _$SignaturePointCopyWith(_SignaturePoint value, $Res Function(_SignaturePoint) _then) = __$SignaturePointCopyWithImpl;
@override @useResult
$Res call({
 double x, double y
});




}
/// @nodoc
class __$SignaturePointCopyWithImpl<$Res>
    implements _$SignaturePointCopyWith<$Res> {
  __$SignaturePointCopyWithImpl(this._self, this._then);

  final _SignaturePoint _self;
  final $Res Function(_SignaturePoint) _then;

/// Create a copy of SignaturePoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? x = null,Object? y = null,}) {
  return _then(_SignaturePoint(
x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as double,y: null == y ? _self.y : y // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$ProofOfDeliveryInput {

 String get shipmentId; String get customerName; String get receiverName; String get notes; List<List<SignaturePoint>> get signatureStrokes; String? get photoPath;
/// Create a copy of ProofOfDeliveryInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProofOfDeliveryInputCopyWith<ProofOfDeliveryInput> get copyWith => _$ProofOfDeliveryInputCopyWithImpl<ProofOfDeliveryInput>(this as ProofOfDeliveryInput, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProofOfDeliveryInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProofOfDeliveryInput&&(identical(other.shipmentId, _this.shipmentId) || other.shipmentId == _this.shipmentId)&&(identical(other.customerName, _this.customerName) || other.customerName == _this.customerName)&&(identical(other.receiverName, _this.receiverName) || other.receiverName == _this.receiverName)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&const DeepCollectionEquality().equals(other.signatureStrokes, _this.signatureStrokes)&&(identical(other.photoPath, _this.photoPath) || other.photoPath == _this.photoPath));
}


@override
int get hashCode {
  final _this = this as ProofOfDeliveryInput;
  return Object.hash(runtimeType,_this.shipmentId,_this.customerName,_this.receiverName,_this.notes,const DeepCollectionEquality().hash(_this.signatureStrokes),_this.photoPath);
}

@override
String toString() {
  final _this = this as ProofOfDeliveryInput;
  return 'ProofOfDeliveryInput(shipmentId: ${_this.shipmentId}, customerName: ${_this.customerName}, receiverName: ${_this.receiverName}, notes: ${_this.notes}, signatureStrokes: ${_this.signatureStrokes}, photoPath: ${_this.photoPath})';
}


}

/// @nodoc
abstract mixin class $ProofOfDeliveryInputCopyWith<$Res>  {
  factory $ProofOfDeliveryInputCopyWith(ProofOfDeliveryInput value, $Res Function(ProofOfDeliveryInput) _then) = _$ProofOfDeliveryInputCopyWithImpl;
@useResult
$Res call({
 String shipmentId, String customerName, String receiverName, String notes, List<List<SignaturePoint>> signatureStrokes, String? photoPath
});




}
/// @nodoc
class _$ProofOfDeliveryInputCopyWithImpl<$Res>
    implements $ProofOfDeliveryInputCopyWith<$Res> {
  _$ProofOfDeliveryInputCopyWithImpl(this._self, this._then);

  final ProofOfDeliveryInput _self;
  final $Res Function(ProofOfDeliveryInput) _then;

/// Create a copy of ProofOfDeliveryInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shipmentId = null,Object? customerName = null,Object? receiverName = null,Object? notes = null,Object? signatureStrokes = null,Object? photoPath = freezed,}) {
  return _then(ProofOfDeliveryInput(
shipmentId: null == shipmentId ? _self.shipmentId : shipmentId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,receiverName: null == receiverName ? _self.receiverName : receiverName // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,signatureStrokes: null == signatureStrokes ? _self.signatureStrokes : signatureStrokes // ignore: cast_nullable_to_non_nullable
as List<List<SignaturePoint>>,photoPath: freezed == photoPath ? _self.photoPath : photoPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProofOfDeliveryInput].
extension ProofOfDeliveryInputPatterns on ProofOfDeliveryInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProofOfDeliveryInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProofOfDeliveryInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProofOfDeliveryInput value)  $default,){
final _that = this;
switch (_that) {
case _ProofOfDeliveryInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProofOfDeliveryInput value)?  $default,){
final _that = this;
switch (_that) {
case _ProofOfDeliveryInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String shipmentId,  String customerName,  String receiverName,  String notes,  List<List<SignaturePoint>> signatureStrokes,  String? photoPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProofOfDeliveryInput() when $default != null:
return $default(_that.shipmentId,_that.customerName,_that.receiverName,_that.notes,_that.signatureStrokes,_that.photoPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String shipmentId,  String customerName,  String receiverName,  String notes,  List<List<SignaturePoint>> signatureStrokes,  String? photoPath)  $default,) {final _that = this;
switch (_that) {
case _ProofOfDeliveryInput():
return $default(_that.shipmentId,_that.customerName,_that.receiverName,_that.notes,_that.signatureStrokes,_that.photoPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String shipmentId,  String customerName,  String receiverName,  String notes,  List<List<SignaturePoint>> signatureStrokes,  String? photoPath)?  $default,) {final _that = this;
switch (_that) {
case _ProofOfDeliveryInput() when $default != null:
return $default(_that.shipmentId,_that.customerName,_that.receiverName,_that.notes,_that.signatureStrokes,_that.photoPath);case _:
  return null;

}
}

}

/// @nodoc


class _ProofOfDeliveryInput implements ProofOfDeliveryInput {
  const _ProofOfDeliveryInput({required this.shipmentId, required this.customerName, required this.receiverName, required this.notes, required  List<List<SignaturePoint>> signatureStrokes, this.photoPath}): _signatureStrokes = signatureStrokes;
  

@override final  String shipmentId;
@override final  String customerName;
@override final  String receiverName;
@override final  String notes;
 final  List<List<SignaturePoint>> _signatureStrokes;
@override List<List<SignaturePoint>> get signatureStrokes {
  if (_signatureStrokes is EqualUnmodifiableListView) return _signatureStrokes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_signatureStrokes);
}

@override final  String? photoPath;

/// Create a copy of ProofOfDeliveryInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProofOfDeliveryInputCopyWith<_ProofOfDeliveryInput> get copyWith => __$ProofOfDeliveryInputCopyWithImpl<_ProofOfDeliveryInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProofOfDeliveryInput&&(identical(other.shipmentId, shipmentId) || other.shipmentId == shipmentId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.receiverName, receiverName) || other.receiverName == receiverName)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other.signatureStrokes, _signatureStrokes)&&(identical(other.photoPath, photoPath) || other.photoPath == photoPath));
}


@override
int get hashCode {
    return Object.hash(runtimeType,shipmentId,customerName,receiverName,notes,const DeepCollectionEquality().hash(_signatureStrokes),photoPath);
}

@override
String toString() {
    return 'ProofOfDeliveryInput(shipmentId: $shipmentId, customerName: $customerName, receiverName: $receiverName, notes: $notes, signatureStrokes: $signatureStrokes, photoPath: $photoPath)';
}


}

/// @nodoc
abstract mixin class _$ProofOfDeliveryInputCopyWith<$Res> implements $ProofOfDeliveryInputCopyWith<$Res> {
  factory _$ProofOfDeliveryInputCopyWith(_ProofOfDeliveryInput value, $Res Function(_ProofOfDeliveryInput) _then) = __$ProofOfDeliveryInputCopyWithImpl;
@override @useResult
$Res call({
 String shipmentId, String customerName, String receiverName, String notes, List<List<SignaturePoint>> signatureStrokes, String? photoPath
});




}
/// @nodoc
class __$ProofOfDeliveryInputCopyWithImpl<$Res>
    implements _$ProofOfDeliveryInputCopyWith<$Res> {
  __$ProofOfDeliveryInputCopyWithImpl(this._self, this._then);

  final _ProofOfDeliveryInput _self;
  final $Res Function(_ProofOfDeliveryInput) _then;

/// Create a copy of ProofOfDeliveryInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shipmentId = null,Object? customerName = null,Object? receiverName = null,Object? notes = null,Object? signatureStrokes = null,Object? photoPath = freezed,}) {
  return _then(_ProofOfDeliveryInput(
shipmentId: null == shipmentId ? _self.shipmentId : shipmentId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,receiverName: null == receiverName ? _self.receiverName : receiverName // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,signatureStrokes: null == signatureStrokes ? _self._signatureStrokes : signatureStrokes // ignore: cast_nullable_to_non_nullable
as List<List<SignaturePoint>>,photoPath: freezed == photoPath ? _self.photoPath : photoPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$ProofOfDelivery {

 String get id; String get shipmentId; String get customerName; String get receiverName; String get notes; List<List<SignaturePoint>> get signatureStrokes; DateTime get capturedAt; String? get photoPath;
/// Create a copy of ProofOfDelivery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProofOfDeliveryCopyWith<ProofOfDelivery> get copyWith => _$ProofOfDeliveryCopyWithImpl<ProofOfDelivery>(this as ProofOfDelivery, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProofOfDelivery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProofOfDelivery&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.shipmentId, _this.shipmentId) || other.shipmentId == _this.shipmentId)&&(identical(other.customerName, _this.customerName) || other.customerName == _this.customerName)&&(identical(other.receiverName, _this.receiverName) || other.receiverName == _this.receiverName)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&const DeepCollectionEquality().equals(other.signatureStrokes, _this.signatureStrokes)&&(identical(other.capturedAt, _this.capturedAt) || other.capturedAt == _this.capturedAt)&&(identical(other.photoPath, _this.photoPath) || other.photoPath == _this.photoPath));
}


@override
int get hashCode {
  final _this = this as ProofOfDelivery;
  return Object.hash(runtimeType,_this.id,_this.shipmentId,_this.customerName,_this.receiverName,_this.notes,const DeepCollectionEquality().hash(_this.signatureStrokes),_this.capturedAt,_this.photoPath);
}

@override
String toString() {
  final _this = this as ProofOfDelivery;
  return 'ProofOfDelivery(id: ${_this.id}, shipmentId: ${_this.shipmentId}, customerName: ${_this.customerName}, receiverName: ${_this.receiverName}, notes: ${_this.notes}, signatureStrokes: ${_this.signatureStrokes}, capturedAt: ${_this.capturedAt}, photoPath: ${_this.photoPath})';
}


}

/// @nodoc
abstract mixin class $ProofOfDeliveryCopyWith<$Res>  {
  factory $ProofOfDeliveryCopyWith(ProofOfDelivery value, $Res Function(ProofOfDelivery) _then) = _$ProofOfDeliveryCopyWithImpl;
@useResult
$Res call({
 String id, String shipmentId, String customerName, String receiverName, String notes, List<List<SignaturePoint>> signatureStrokes, DateTime capturedAt, String? photoPath
});




}
/// @nodoc
class _$ProofOfDeliveryCopyWithImpl<$Res>
    implements $ProofOfDeliveryCopyWith<$Res> {
  _$ProofOfDeliveryCopyWithImpl(this._self, this._then);

  final ProofOfDelivery _self;
  final $Res Function(ProofOfDelivery) _then;

/// Create a copy of ProofOfDelivery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? shipmentId = null,Object? customerName = null,Object? receiverName = null,Object? notes = null,Object? signatureStrokes = null,Object? capturedAt = null,Object? photoPath = freezed,}) {
  return _then(ProofOfDelivery(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,shipmentId: null == shipmentId ? _self.shipmentId : shipmentId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,receiverName: null == receiverName ? _self.receiverName : receiverName // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,signatureStrokes: null == signatureStrokes ? _self.signatureStrokes : signatureStrokes // ignore: cast_nullable_to_non_nullable
as List<List<SignaturePoint>>,capturedAt: null == capturedAt ? _self.capturedAt : capturedAt // ignore: cast_nullable_to_non_nullable
as DateTime,photoPath: freezed == photoPath ? _self.photoPath : photoPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProofOfDelivery].
extension ProofOfDeliveryPatterns on ProofOfDelivery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProofOfDelivery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProofOfDelivery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProofOfDelivery value)  $default,){
final _that = this;
switch (_that) {
case _ProofOfDelivery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProofOfDelivery value)?  $default,){
final _that = this;
switch (_that) {
case _ProofOfDelivery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String shipmentId,  String customerName,  String receiverName,  String notes,  List<List<SignaturePoint>> signatureStrokes,  DateTime capturedAt,  String? photoPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProofOfDelivery() when $default != null:
return $default(_that.id,_that.shipmentId,_that.customerName,_that.receiverName,_that.notes,_that.signatureStrokes,_that.capturedAt,_that.photoPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String shipmentId,  String customerName,  String receiverName,  String notes,  List<List<SignaturePoint>> signatureStrokes,  DateTime capturedAt,  String? photoPath)  $default,) {final _that = this;
switch (_that) {
case _ProofOfDelivery():
return $default(_that.id,_that.shipmentId,_that.customerName,_that.receiverName,_that.notes,_that.signatureStrokes,_that.capturedAt,_that.photoPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String shipmentId,  String customerName,  String receiverName,  String notes,  List<List<SignaturePoint>> signatureStrokes,  DateTime capturedAt,  String? photoPath)?  $default,) {final _that = this;
switch (_that) {
case _ProofOfDelivery() when $default != null:
return $default(_that.id,_that.shipmentId,_that.customerName,_that.receiverName,_that.notes,_that.signatureStrokes,_that.capturedAt,_that.photoPath);case _:
  return null;

}
}

}

/// @nodoc


class _ProofOfDelivery implements ProofOfDelivery {
  const _ProofOfDelivery({required this.id, required this.shipmentId, required this.customerName, required this.receiverName, required this.notes, required  List<List<SignaturePoint>> signatureStrokes, required this.capturedAt, this.photoPath}): _signatureStrokes = signatureStrokes;
  

@override final  String id;
@override final  String shipmentId;
@override final  String customerName;
@override final  String receiverName;
@override final  String notes;
 final  List<List<SignaturePoint>> _signatureStrokes;
@override List<List<SignaturePoint>> get signatureStrokes {
  if (_signatureStrokes is EqualUnmodifiableListView) return _signatureStrokes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_signatureStrokes);
}

@override final  DateTime capturedAt;
@override final  String? photoPath;

/// Create a copy of ProofOfDelivery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProofOfDeliveryCopyWith<_ProofOfDelivery> get copyWith => __$ProofOfDeliveryCopyWithImpl<_ProofOfDelivery>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProofOfDelivery&&(identical(other.id, id) || other.id == id)&&(identical(other.shipmentId, shipmentId) || other.shipmentId == shipmentId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.receiverName, receiverName) || other.receiverName == receiverName)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other.signatureStrokes, _signatureStrokes)&&(identical(other.capturedAt, capturedAt) || other.capturedAt == capturedAt)&&(identical(other.photoPath, photoPath) || other.photoPath == photoPath));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,shipmentId,customerName,receiverName,notes,const DeepCollectionEquality().hash(_signatureStrokes),capturedAt,photoPath);
}

@override
String toString() {
    return 'ProofOfDelivery(id: $id, shipmentId: $shipmentId, customerName: $customerName, receiverName: $receiverName, notes: $notes, signatureStrokes: $signatureStrokes, capturedAt: $capturedAt, photoPath: $photoPath)';
}


}

/// @nodoc
abstract mixin class _$ProofOfDeliveryCopyWith<$Res> implements $ProofOfDeliveryCopyWith<$Res> {
  factory _$ProofOfDeliveryCopyWith(_ProofOfDelivery value, $Res Function(_ProofOfDelivery) _then) = __$ProofOfDeliveryCopyWithImpl;
@override @useResult
$Res call({
 String id, String shipmentId, String customerName, String receiverName, String notes, List<List<SignaturePoint>> signatureStrokes, DateTime capturedAt, String? photoPath
});




}
/// @nodoc
class __$ProofOfDeliveryCopyWithImpl<$Res>
    implements _$ProofOfDeliveryCopyWith<$Res> {
  __$ProofOfDeliveryCopyWithImpl(this._self, this._then);

  final _ProofOfDelivery _self;
  final $Res Function(_ProofOfDelivery) _then;

/// Create a copy of ProofOfDelivery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? shipmentId = null,Object? customerName = null,Object? receiverName = null,Object? notes = null,Object? signatureStrokes = null,Object? capturedAt = null,Object? photoPath = freezed,}) {
  return _then(_ProofOfDelivery(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,shipmentId: null == shipmentId ? _self.shipmentId : shipmentId // ignore: cast_nullable_to_non_nullable
as String,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,receiverName: null == receiverName ? _self.receiverName : receiverName // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,signatureStrokes: null == signatureStrokes ? _self._signatureStrokes : signatureStrokes // ignore: cast_nullable_to_non_nullable
as List<List<SignaturePoint>>,capturedAt: null == capturedAt ? _self.capturedAt : capturedAt // ignore: cast_nullable_to_non_nullable
as DateTime,photoPath: freezed == photoPath ? _self.photoPath : photoPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
