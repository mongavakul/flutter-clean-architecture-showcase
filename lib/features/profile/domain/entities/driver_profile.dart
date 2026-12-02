import 'package:freezed_annotation/freezed_annotation.dart';

part 'driver_profile.freezed.dart';

/// Driver profile, vehicle assignment, availability, and lifetime performance.
@freezed
abstract class DriverProfile with _$DriverProfile {
  const DriverProfile._();

  const factory DriverProfile({
    required String id,
    required String name,
    required String email,
    required String phone,
    required String vehicleModel,
    required String vehiclePlate,
    required String licenseNumber,
    required bool isOnline,
    required int totalDeliveries,
    required int completedDeliveries,
  }) = _DriverProfile;

  double get completionRate =>
      totalDeliveries == 0 ? 0.0 : completedDeliveries / totalDeliveries;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'DR';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }
}
