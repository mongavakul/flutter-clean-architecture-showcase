import 'package:fleetflow/core/errors/failures.dart';
import 'package:fleetflow/core/errors/result.dart';
import 'package:fleetflow/features/delivery/domain/entities/proof_of_delivery.dart';
import 'package:fleetflow/features/shipments/data/datasources/shipment_local_datasource.dart';
import 'package:fleetflow/features/shipments/data/datasources/shipment_remote_datasource.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:fleetflow/features/shipments/domain/repositories/shipment_repository.dart';
import 'package:fleetflow/features/shipments/domain/rules/shipment_status_rules.dart';

class ShipmentRepositoryImpl implements ShipmentRepository {
  ShipmentRepositoryImpl({
    required this._localDataSource,
    required this._remoteDataSource,
  });

  final ShipmentLocalDataSource _localDataSource;
  final ShipmentRemoteDataSource _remoteDataSource;

  @override
  Stream<List<Shipment>> watchShipments() =>
      _localDataSource.watchAllShipments();

  @override
  Stream<Shipment?> watchShipmentById(String shipmentId) =>
      _localDataSource.watchShipmentById(shipmentId);

  @override
  Future<Result<List<Shipment>>> getShipments() async {
    try {
      final shipments = await _localDataSource.getAllShipments();
      return Success(shipments);
    } catch (error) {
      return ResultFailure(DatabaseFailure('Failed to load shipments: $error'));
    }
  }

  @override
  Future<Result<Shipment>> getShipmentById(String shipmentId) async {
    try {
      final shipment = await _localDataSource.getShipmentById(shipmentId);
      if (shipment == null) {
        return ResultFailure(
          NotFoundFailure('Shipment $shipmentId was not found.'),
        );
      }
      return Success(shipment);
    } catch (error) {
      return ResultFailure(
        DatabaseFailure('Failed to load shipment $shipmentId: $error'),
      );
    }
  }

  @override
  Future<Result<Shipment>> transitionStatus({
    required String shipmentId,
    required ShipmentStatus targetStatus,
    required String eventTitle,
    required String eventDescription,
    String? failureReason,
  }) async {
    try {
      final current = await _localDataSource.getShipmentById(shipmentId);
      if (current == null) {
        return ResultFailure(
          NotFoundFailure('Shipment $shipmentId was not found.'),
        );
      }
      if (!ShipmentStatusRules.canTransition(current.status, targetStatus)) {
        return ResultFailure(
          StateTransitionFailure(
            'Invalid transition from ${current.status.label} to ${targetStatus.label}.',
          ),
        );
      }

      final updated = await _localDataSource.updateShipmentStatus(
        shipmentId: shipmentId,
        targetStatus: targetStatus,
        eventTitle: eventTitle,
        eventDescription: eventDescription,
        failureReason: failureReason,
      );

      await _remoteDataSource.pushStatusUpdate(
        shipmentId: shipmentId,
        status: targetStatus,
        failureReason: failureReason,
      );

      return Success(updated);
    } catch (error) {
      return ResultFailure(
        DatabaseFailure('Failed to update shipment status: $error'),
      );
    }
  }

  @override
  Future<Result<Shipment>> completeDelivery(ProofOfDeliveryInput input) async {
    try {
      final current = await _localDataSource.getShipmentById(input.shipmentId);
      if (current == null) {
        return ResultFailure(
          NotFoundFailure('Shipment ${input.shipmentId} was not found.'),
        );
      }
      if (!ShipmentStatusRules.canTransition(
        current.status,
        ShipmentStatus.delivered,
      )) {
        return ResultFailure(
          StateTransitionFailure(
            'Shipment ${current.referenceNumber} cannot be completed from ${current.status.label}.',
          ),
        );
      }

      final updated = await _localDataSource.saveProofOfDeliveryAndComplete(
        input,
      );
      await _remoteDataSource.pushStatusUpdate(
        shipmentId: input.shipmentId,
        status: ShipmentStatus.delivered,
      );
      return Success(updated);
    } catch (error) {
      return ResultFailure(
        DatabaseFailure('Failed to complete delivery: $error'),
      );
    }
  }

  @override
  Future<Result<ProofOfDelivery?>> getProofOfDelivery(String shipmentId) async {
    try {
      final pod = await _localDataSource.getProofOfDelivery(shipmentId);
      return Success(pod);
    } catch (error) {
      return ResultFailure(
        DatabaseFailure('Failed to fetch proof of delivery: $error'),
      );
    }
  }
}
