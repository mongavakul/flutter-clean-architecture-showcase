import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:fleetflow/core/database/database_seeder.dart';

part 'app_database.g.dart';

/// Driver profile and local authentication session table.
class Drivers extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get email => text()();
  TextColumn get phone => text()();
  TextColumn get vehicleModel => text()();
  TextColumn get vehiclePlate => text()();
  TextColumn get licenseNumber => text()();
  BoolColumn get isOnline => boolean().withDefault(const Constant(true))();
  BoolColumn get rememberMe => boolean().withDefault(const Constant(true))();
  BoolColumn get isLoggedIn => boolean().withDefault(const Constant(false))();
  IntColumn get baseTotalDeliveries =>
      integer().withDefault(const Constant(142))();
  IntColumn get baseCompletedDeliveries =>
      integer().withDefault(const Constant(136))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Core shipment assignments table.
class Shipments extends Table {
  TextColumn get id => text()();
  TextColumn get referenceNumber => text()();
  TextColumn get customerId => text()();
  TextColumn get customerName => text()();
  TextColumn get customerPhone => text()();
  TextColumn get customerEmail => text()();
  TextColumn get pickupHubName => text()();
  TextColumn get pickupAddress => text()();
  RealColumn get pickupLat => real()();
  RealColumn get pickupLng => real()();
  TextColumn get deliveryAddress => text()();
  RealColumn get deliveryLat => real()();
  RealColumn get deliveryLng => real()();
  TextColumn get packageDescription => text()();
  RealColumn get packageWeightKg => real()();
  IntColumn get packageCount => integer()();
  TextColumn get deliveryInstructions => text()();
  TextColumn get priority => text()();
  TextColumn get status => text()();
  DateTimeColumn get expectedDeliveryAt => dateTime()();
  IntColumn get estimatedDurationMinutes => integer()();
  RealColumn get distanceKm => real()();
  TextColumn get failureReason => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Immutable timeline events recorded for each shipment lifecycle transition.
class ShipmentEvents extends Table {
  TextColumn get id => text()();
  TextColumn get shipmentId => text()();
  TextColumn get status => text()();
  TextColumn get title => text()();
  TextColumn get description => text()();
  DateTimeColumn get timestamp => dateTime()();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Captured proof of delivery records persisted locally.
class ProofOfDeliveries extends Table {
  TextColumn get id => text()();
  TextColumn get shipmentId => text()();
  TextColumn get customerName => text()();
  TextColumn get receiverName => text()();
  TextColumn get notes => text()();
  TextColumn get signaturePointsJson => text()();
  TextColumn get photoPath => text().nullable()();
  DateTimeColumn get capturedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(tables: [Drivers, Shipments, ShipmentEvents, ProofOfDeliveries])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await DatabaseSeeder(this).seedIfEmpty();
    },
    onUpgrade: (m, from, to) async {},
  );

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'fleetflow_local_db');
  }
}
