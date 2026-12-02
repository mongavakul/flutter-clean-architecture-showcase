import 'package:drift/drift.dart';
import 'package:fleetflow/core/constants/app_constants.dart';
import 'package:fleetflow/core/database/app_database.dart';
import 'package:fleetflow/features/authentication/domain/entities/driver_session.dart';

/// Local Drift data source for persisting driver authentication session.
class AuthLocalDataSource {
  AuthLocalDataSource(this._db);

  final AppDatabase _db;

  Future<DriverSession?> getCurrentSession() async {
    final driver = await (_db.select(
      _db.drivers,
    )..where((d) => d.id.equals(AppConstants.demoDriverId))).getSingleOrNull();

    if (driver == null) return null;
    if (!driver.isLoggedIn) {
      return DriverSession(
        driverId: driver.id,
        name: driver.name,
        email: driver.email,
        isLoggedIn: false,
        rememberMe: driver.rememberMe,
      );
    }

    return DriverSession(
      driverId: driver.id,
      name: driver.name,
      email: driver.email,
      isLoggedIn: true,
      rememberMe: driver.rememberMe,
    );
  }

  Future<DriverSession> saveLoggedInSession({
    required String email,
    required bool rememberMe,
  }) async {
    await (_db.update(
      _db.drivers,
    )..where((d) => d.id.equals(AppConstants.demoDriverId))).write(
      DriversCompanion(
        email: Value(email),
        isLoggedIn: const Value(true),
        rememberMe: Value(rememberMe),
      ),
    );

    final updated = await (_db.select(
      _db.drivers,
    )..where((d) => d.id.equals(AppConstants.demoDriverId))).getSingle();

    return DriverSession(
      driverId: updated.id,
      name: updated.name,
      email: updated.email,
      isLoggedIn: updated.isLoggedIn,
      rememberMe: updated.rememberMe,
    );
  }

  Future<void> clearSession() async {
    await (_db.update(_db.drivers)
          ..where((d) => d.id.equals(AppConstants.demoDriverId)))
        .write(const DriversCompanion(isLoggedIn: Value(false)));
  }
}
