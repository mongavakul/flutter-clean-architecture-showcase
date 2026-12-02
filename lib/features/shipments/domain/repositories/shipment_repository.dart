import 'package:fleetflow/core/errors/result.dart';
import 'package:fleetflow/features/delivery/domain/entities/proof_of_delivery.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';

/// Contract for querying and mutating shipments and delivery proof records.
abstract interface class ShipmentRepository {
  Stream<List<Shipment>> watchShipments();

  Stream<Shipment?> watchShipmentById(String shipmentId);

  Future<Result<List<Shipment>>> getShipments();

  Future<Result<Shipment>> getShipmentById(String shipmentId);

  Future<Result<Shipment>> transitionStatus({
    required String shipmentId,
    required ShipmentStatus targetStatus,
    required String eventTitle,
    required String eventDescription,
    String? failureReason,
  });

  Future<Result<Shipment>> completeDelivery(ProofOfDeliveryInput input);

  Future<Result<ProofOfDelivery?>> getProofOfDelivery(String shipmentId);
}
