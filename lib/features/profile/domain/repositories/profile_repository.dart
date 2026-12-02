import 'package:fleetflow/core/errors/result.dart';
import 'package:fleetflow/features/profile/domain/entities/driver_profile.dart';

/// Contract for driver profile and online/offline availability persistence.
abstract interface class ProfileRepository {
  Stream<DriverProfile?> watchProfile();

  Future<Result<DriverProfile>> getProfile();

  Future<Result<DriverProfile>> setAvailability({required bool isOnline});
}
