import 'package:freezed_annotation/freezed_annotation.dart';

part 'driver_session.freezed.dart';

/// Authenticated driver session state stored locally.
@freezed
abstract class DriverSession with _$DriverSession {
  const factory DriverSession({
    required String driverId,
    required String name,
    required String email,
    required bool isLoggedIn,
    required bool rememberMe,
  }) = _DriverSession;
}
