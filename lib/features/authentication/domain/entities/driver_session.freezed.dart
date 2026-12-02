// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'driver_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DriverSession {

 String get driverId; String get name; String get email; bool get isLoggedIn; bool get rememberMe;
/// Create a copy of DriverSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DriverSessionCopyWith<DriverSession> get copyWith => _$DriverSessionCopyWithImpl<DriverSession>(this as DriverSession, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DriverSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DriverSession&&(identical(other.driverId, _this.driverId) || other.driverId == _this.driverId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.isLoggedIn, _this.isLoggedIn) || other.isLoggedIn == _this.isLoggedIn)&&(identical(other.rememberMe, _this.rememberMe) || other.rememberMe == _this.rememberMe));
}


@override
int get hashCode {
  final _this = this as DriverSession;
  return Object.hash(runtimeType,_this.driverId,_this.name,_this.email,_this.isLoggedIn,_this.rememberMe);
}

@override
String toString() {
  final _this = this as DriverSession;
  return 'DriverSession(driverId: ${_this.driverId}, name: ${_this.name}, email: ${_this.email}, isLoggedIn: ${_this.isLoggedIn}, rememberMe: ${_this.rememberMe})';
}


}

/// @nodoc
abstract mixin class $DriverSessionCopyWith<$Res>  {
  factory $DriverSessionCopyWith(DriverSession value, $Res Function(DriverSession) _then) = _$DriverSessionCopyWithImpl;
@useResult
$Res call({
 String driverId, String name, String email, bool isLoggedIn, bool rememberMe
});




}
/// @nodoc
class _$DriverSessionCopyWithImpl<$Res>
    implements $DriverSessionCopyWith<$Res> {
  _$DriverSessionCopyWithImpl(this._self, this._then);

  final DriverSession _self;
  final $Res Function(DriverSession) _then;

/// Create a copy of DriverSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? driverId = null,Object? name = null,Object? email = null,Object? isLoggedIn = null,Object? rememberMe = null,}) {
  return _then(DriverSession(
driverId: null == driverId ? _self.driverId : driverId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,isLoggedIn: null == isLoggedIn ? _self.isLoggedIn : isLoggedIn // ignore: cast_nullable_to_non_nullable
as bool,rememberMe: null == rememberMe ? _self.rememberMe : rememberMe // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DriverSession].
extension DriverSessionPatterns on DriverSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DriverSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DriverSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DriverSession value)  $default,){
final _that = this;
switch (_that) {
case _DriverSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DriverSession value)?  $default,){
final _that = this;
switch (_that) {
case _DriverSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String driverId,  String name,  String email,  bool isLoggedIn,  bool rememberMe)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DriverSession() when $default != null:
return $default(_that.driverId,_that.name,_that.email,_that.isLoggedIn,_that.rememberMe);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String driverId,  String name,  String email,  bool isLoggedIn,  bool rememberMe)  $default,) {final _that = this;
switch (_that) {
case _DriverSession():
return $default(_that.driverId,_that.name,_that.email,_that.isLoggedIn,_that.rememberMe);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String driverId,  String name,  String email,  bool isLoggedIn,  bool rememberMe)?  $default,) {final _that = this;
switch (_that) {
case _DriverSession() when $default != null:
return $default(_that.driverId,_that.name,_that.email,_that.isLoggedIn,_that.rememberMe);case _:
  return null;

}
}

}

/// @nodoc


class _DriverSession implements DriverSession {
  const _DriverSession({required this.driverId, required this.name, required this.email, required this.isLoggedIn, required this.rememberMe});
  

@override final  String driverId;
@override final  String name;
@override final  String email;
@override final  bool isLoggedIn;
@override final  bool rememberMe;

/// Create a copy of DriverSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DriverSessionCopyWith<_DriverSession> get copyWith => __$DriverSessionCopyWithImpl<_DriverSession>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DriverSession&&(identical(other.driverId, driverId) || other.driverId == driverId)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.isLoggedIn, isLoggedIn) || other.isLoggedIn == isLoggedIn)&&(identical(other.rememberMe, rememberMe) || other.rememberMe == rememberMe));
}


@override
int get hashCode {
    return Object.hash(runtimeType,driverId,name,email,isLoggedIn,rememberMe);
}

@override
String toString() {
    return 'DriverSession(driverId: $driverId, name: $name, email: $email, isLoggedIn: $isLoggedIn, rememberMe: $rememberMe)';
}


}

/// @nodoc
abstract mixin class _$DriverSessionCopyWith<$Res> implements $DriverSessionCopyWith<$Res> {
  factory _$DriverSessionCopyWith(_DriverSession value, $Res Function(_DriverSession) _then) = __$DriverSessionCopyWithImpl;
@override @useResult
$Res call({
 String driverId, String name, String email, bool isLoggedIn, bool rememberMe
});




}
/// @nodoc
class __$DriverSessionCopyWithImpl<$Res>
    implements _$DriverSessionCopyWith<$Res> {
  __$DriverSessionCopyWithImpl(this._self, this._then);

  final _DriverSession _self;
  final $Res Function(_DriverSession) _then;

/// Create a copy of DriverSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? driverId = null,Object? name = null,Object? email = null,Object? isLoggedIn = null,Object? rememberMe = null,}) {
  return _then(_DriverSession(
driverId: null == driverId ? _self.driverId : driverId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,isLoggedIn: null == isLoggedIn ? _self.isLoggedIn : isLoggedIn // ignore: cast_nullable_to_non_nullable
as bool,rememberMe: null == rememberMe ? _self.rememberMe : rememberMe // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
