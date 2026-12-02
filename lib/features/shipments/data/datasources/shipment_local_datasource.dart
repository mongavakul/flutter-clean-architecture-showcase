import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:fleetflow/core/database/app_database.dart' as db;
import 'package:fleetflow/features/delivery/domain/entities/proof_of_delivery.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';

/// Local Drift SQLite data source for shipments, timeline events, and PODs.
class ShipmentLocalDataSource {
  ShipmentLocalDataSource(this._database);

  final db.AppDatabase _database;

  Stream<List<Shipment>> watchAllShipments() {
    final query = _database.select(_database.shipments)
      ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]);
    return query.watch().asyncMap(_hydrateShipments);
  }

  Stream<Shipment?> watchShipmentById(String shipmentId) {
    final query = _database.select(_database.shipments)
      ..where((t) => t.id.equals(shipmentId));
    return query.watchSingleOrNull().asyncMap((row) async {
      if (row == null) return null;
      final hydrated = await _hydrateShipments([row]);
      return hydrated.firstOrNull;
    });
  }

  Future<List<Shipment>> getAllShipments() async {
    final rows = await (_database.select(
      _database.shipments,
    )..orderBy([(t) => OrderingTerm.desc(t.updatedAt)])).get();
    return _hydrateShipments(rows);
  }

  Future<Shipment?> getShipmentById(String shipmentId) async {
    final row = await (_database.select(
      _database.shipments,
    )..where((t) => t.id.equals(shipmentId))).getSingleOrNull();
    if (row == null) return null;
    final hydrated = await _hydrateShipments([row]);
    return hydrated.firstOrNull;
  }

  Future<Shipment> updateShipmentStatus({
    required String shipmentId,
    required ShipmentStatus targetStatus,
    required String eventTitle,
    required String eventDescription,
    String? failureReason,
  }) async {
    final now = DateTime.now();
    await _database.transaction(() async {
      await (_database.update(
        _database.shipments,
      )..where((t) => t.id.equals(shipmentId))).write(
        db.ShipmentsCompanion(
          status: Value(targetStatus.name),
          failureReason: Value(failureReason),
          updatedAt: Value(now),
        ),
      );

      await _database
          .into(_database.shipmentEvents)
          .insert(
            db.ShipmentEventsCompanion.insert(
              id: 'evt-${now.microsecondsSinceEpoch}',
              shipmentId: shipmentId,
              status: targetStatus.name,
              title: eventTitle,
              description: eventDescription,
              timestamp: now,
            ),
          );
    });

    final updated = await getShipmentById(shipmentId);
    if (updated == null) {
      throw StateError('Shipment $shipmentId disappeared after update.');
    }
    return updated;
  }

  Future<Shipment> saveProofOfDeliveryAndComplete(
    ProofOfDeliveryInput input,
  ) async {
    final now = DateTime.now();
    final strokesJson = jsonEncode(
      input.signatureStrokes
          .map((stroke) => stroke.map((p) => p.toJson()).toList())
          .toList(),
    );

    await _database.transaction(() async {
      await _database
          .into(_database.proofOfDeliveries)
          .insertOnConflictUpdate(
            db.ProofOfDeliveriesCompanion.insert(
              id: 'pod-${input.shipmentId}',
              shipmentId: input.shipmentId,
              customerName: input.customerName,
              receiverName: input.receiverName,
              notes: input.notes,
              signaturePointsJson: strokesJson,
              photoPath: Value(input.photoPath),
              capturedAt: now,
            ),
          );

      await (_database.update(
        _database.shipments,
      )..where((t) => t.id.equals(input.shipmentId))).write(
        db.ShipmentsCompanion(
          status: Value(ShipmentStatus.delivered.name),
          updatedAt: Value(now),
        ),
      );

      await _database
          .into(_database.shipmentEvents)
          .insert(
            db.ShipmentEventsCompanion.insert(
              id: 'evt-${now.microsecondsSinceEpoch}',
              shipmentId: input.shipmentId,
              status: ShipmentStatus.delivered.name,
              title: 'Delivered & POD Captured',
              description: 'Signed by ${input.receiverName}.',
              timestamp: now,
            ),
          );
    });

    final updated = await getShipmentById(input.shipmentId);
    if (updated == null) {
      throw StateError('Shipment ${input.shipmentId} not found.');
    }
    return updated;
  }

  Future<ProofOfDelivery?> getProofOfDelivery(String shipmentId) async {
    final row = await (_database.select(
      _database.proofOfDeliveries,
    )..where((t) => t.shipmentId.equals(shipmentId))).getSingleOrNull();
    if (row == null) return null;

    final rawStrokes = jsonDecode(row.signaturePointsJson) as List<dynamic>;
    final strokes = rawStrokes
        .map(
          (stroke) => (stroke as List<dynamic>)
              .map(
                (point) =>
                    SignaturePoint.fromJson(point as Map<String, dynamic>),
              )
              .toList(),
        )
        .toList();

    return ProofOfDelivery(
      id: row.id,
      shipmentId: row.shipmentId,
      customerName: row.customerName,
      receiverName: row.receiverName,
      notes: row.notes,
      signatureStrokes: strokes,
      capturedAt: row.capturedAt,
      photoPath: row.photoPath,
    );
  }

  Future<List<Shipment>> _hydrateShipments(List<db.Shipment> rows) async {
    if (rows.isEmpty) return [];

    final ids = rows.map((r) => r.id).toList();
    final eventRows =
        await (_database.select(_database.shipmentEvents)
              ..where((e) => e.shipmentId.isIn(ids))
              ..orderBy([(e) => OrderingTerm.asc(e.timestamp)]))
            .get();

    final podRows = await (_database.select(
      _database.proofOfDeliveries,
    )..where((p) => p.shipmentId.isIn(ids))).get();

    final eventsByShipment = <String, List<ShipmentEvent>>{};
    for (final row in eventRows) {
      eventsByShipment
          .putIfAbsent(row.shipmentId, () => [])
          .add(
            ShipmentEvent(
              id: row.id,
              shipmentId: row.shipmentId,
              status: ShipmentStatus.fromStorage(row.status),
              title: row.title,
              description: row.description,
              timestamp: row.timestamp,
              latitude: row.latitude,
              longitude: row.longitude,
            ),
          );
    }

    final podByShipment = <String, ProofOfDeliverySummary>{};
    for (final row in podRows) {
      podByShipment[row.shipmentId] = ProofOfDeliverySummary(
        id: row.id,
        receiverName: row.receiverName,
        notes: row.notes,
        capturedAt: row.capturedAt,
        photoPath: row.photoPath,
        hasSignature: row.signaturePointsJson.length > 4,
      );
    }

    return rows.map((row) {
      return Shipment(
        id: row.id,
        referenceNumber: row.referenceNumber,
        customer: CustomerContact(
          id: row.customerId,
          name: row.customerName,
          phone: row.customerPhone,
          email: row.customerEmail,
        ),
        pickup: ShipmentLocation(
          hubName: row.pickupHubName,
          address: row.pickupAddress,
          latitude: row.pickupLat,
          longitude: row.pickupLng,
        ),
        delivery: ShipmentLocation(
          address: row.deliveryAddress,
          latitude: row.deliveryLat,
          longitude: row.deliveryLng,
        ),
        packageDescription: row.packageDescription,
        packageWeightKg: row.packageWeightKg,
        packageCount: row.packageCount,
        deliveryInstructions: row.deliveryInstructions,
        priority: ShipmentPriority.fromStorage(row.priority),
        status: ShipmentStatus.fromStorage(row.status),
        expectedDeliveryAt: row.expectedDeliveryAt,
        estimatedDurationMinutes: row.estimatedDurationMinutes,
        distanceKm: row.distanceKm,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
        failureReason: row.failureReason,
        timeline: eventsByShipment[row.id] ?? const [],
        proofOfDelivery: podByShipment[row.id],
      );
    }).toList();
  }
}
