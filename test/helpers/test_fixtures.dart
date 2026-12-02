import 'package:fleetflow/features/delivery/domain/entities/proof_of_delivery.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';

/// Shared builders for unit and widget tests.
Shipment buildTestShipment({
  String id = 'shp-test-1',
  String referenceNumber = 'FF-2026-9001',
  ShipmentStatus status = ShipmentStatus.assigned,
  ShipmentPriority priority = ShipmentPriority.high,
  DateTime? expectedDeliveryAt,
  List<ShipmentEvent>? timeline,
}) {
  final now = DateTime(2026, 12, 2, 10, 0);
  return Shipment(
    id: id,
    referenceNumber: referenceNumber,
    customer: const CustomerContact(
      id: 'cust-test-1',
      name: 'Apex Medical Supply',
      phone: '+1 (415) 555-0112',
      email: 'ops@apex.example.com',
    ),
    pickup: const ShipmentLocation(
      hubName: 'South SF Hub',
      address: '480 Harbor Way, South SF, CA',
      latitude: 37.6547,
      longitude: -122.3886,
    ),
    delivery: const ShipmentLocation(
      address: '505 Parnassus Ave, San Francisco, CA',
      latitude: 37.7631,
      longitude: -122.4586,
    ),
    packageDescription: 'Diagnostic Kits',
    packageWeightKg: 14.2,
    packageCount: 2,
    deliveryInstructions: 'Deliver to Loading Dock B.',
    priority: priority,
    status: status,
    expectedDeliveryAt: expectedDeliveryAt ?? now.add(const Duration(hours: 2)),
    estimatedDurationMinutes: 25,
    distanceKm: 14.5,
    createdAt: now.subtract(const Duration(hours: 2)),
    updatedAt: now,
    timeline:
        timeline ??
        [
          ShipmentEvent(
            id: 'evt-1',
            shipmentId: id,
            status: status,
            title: 'Status: ${status.label}',
            description: 'Initial test event',
            timestamp: now,
          ),
        ],
  );
}

ProofOfDeliveryInput buildTestPodInput({
  String shipmentId = 'shp-test-1',
  String customerName = 'Apex Medical Supply',
  String receiverName = 'Jordan Lee',
  String notes = 'Left at reception',
  List<List<SignaturePoint>>? signatureStrokes,
  String? photoPath,
}) {
  return ProofOfDeliveryInput(
    shipmentId: shipmentId,
    customerName: customerName,
    receiverName: receiverName,
    notes: notes,
    signatureStrokes:
        signatureStrokes ??
        const [
          [SignaturePoint(x: 10, y: 20), SignaturePoint(x: 40, y: 35)],
        ],
    photoPath: photoPath,
  );
}
