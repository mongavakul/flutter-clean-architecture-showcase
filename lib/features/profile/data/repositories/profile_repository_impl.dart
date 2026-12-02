import 'package:drift/drift.dart';
import 'package:fleetflow/core/constants/app_constants.dart';
import 'package:fleetflow/core/database/app_database.dart';
import 'package:fleetflow/core/errors/failures.dart';
import 'package:fleetflow/core/errors/result.dart';
import 'package:fleetflow/features/profile/domain/entities/driver_profile.dart';
import 'package:fleetflow/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Stream<DriverProfile?> watchProfile() {
    final driverStream =
        (_db.select(_db.drivers)
              ..where((d) => d.id.equals(AppConstants.demoDriverId)))
            .watchSingleOrNull();

    return driverStream.asyncMap((driver) async {
      if (driver == null) return null;
      return _buildProfile(driver);
    });
  }

  @override
  Future<Result<DriverProfile>> getProfile() async {
    try {
      final driver =
          await (_db.select(_db.drivers)
                ..where((d) => d.id.equals(AppConstants.demoDriverId)))
              .getSingleOrNull();
      if (driver == null) {
        return const ResultFailure(
          NotFoundFailure('Driver profile not found.'),
        );
      }
      return Success(await _buildProfile(driver));
    } catch (error) {
      return ResultFailure(
        DatabaseFailure('Failed to fetch driver profile: $error'),
      );
    }
  }

  @override
  Future<Result<DriverProfile>> setAvailability({
    required bool isOnline,
  }) async {
    try {
      await (_db.update(_db.drivers)
            ..where((d) => d.id.equals(AppConstants.demoDriverId)))
          .write(DriversCompanion(isOnline: Value(isOnline)));
      return await getProfile();
    } catch (error) {
      return ResultFailure(
        DatabaseFailure('Failed to update availability status: $error'),
      );
    }
  }

  Future<DriverProfile> _buildProfile(Driver driver) async {
    final allShipments = await _db.select(_db.shipments).get();
    final sessionCompleted = allShipments
        .where((s) => s.status == 'delivered')
        .length;
    final sessionTotal = allShipments.length;

    return DriverProfile(
      id: driver.id,
      name: driver.name,
      email: driver.email,
      phone: driver.phone,
      vehicleModel: driver.vehicleModel,
      vehiclePlate: driver.vehiclePlate,
      licenseNumber: driver.licenseNumber,
      isOnline: driver.isOnline,
      totalDeliveries: driver.baseTotalDeliveries + sessionTotal,
      completedDeliveries: driver.baseCompletedDeliveries + sessionCompleted,
    );
  }
}
