import 'package:fleetflow/core/errors/failures.dart';
import 'package:fleetflow/core/errors/result.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:fleetflow/features/shipments/domain/repositories/shipment_repository.dart';
import 'package:fleetflow/features/shipments/domain/rules/shipment_status_rules.dart';

class GetShipmentsUseCase {
  const GetShipmentsUseCase(this._repository);

  final ShipmentRepository _repository;

  Future<Result<List<Shipment>>> call() => _repository.getShipments();
}

class WatchShipmentsUseCase {
  const WatchShipmentsUseCase(this._repository);

  final ShipmentRepository _repository;

  Stream<List<Shipment>> call() => _repository.watchShipments();
}

class GetShipmentDetailsUseCase {
  const GetShipmentDetailsUseCase(this._repository);

  final ShipmentRepository _repository;

  Future<Result<Shipment>> call(String shipmentId) =>
      _repository.getShipmentById(shipmentId);
}

class AcceptShipmentUseCase {
  const AcceptShipmentUseCase(this._repository);

  final ShipmentRepository _repository;

  Future<Result<Shipment>> call(String shipmentId) {
    return _transitionWithCheck(
      repository: _repository,
      shipmentId: shipmentId,
      targetStatus: ShipmentStatus.accepted,
      eventTitle: 'Shipment Accepted',
      eventDescription: 'Driver accepted shipment assignment.',
    );
  }
}

class ConfirmPickupUseCase {
  const ConfirmPickupUseCase(this._repository);

  final ShipmentRepository _repository;

  Future<Result<Shipment>> call(String shipmentId) {
    return _transitionWithCheck(
      repository: _repository,
      shipmentId: shipmentId,
      targetStatus: ShipmentStatus.pickedUp,
      eventTitle: 'Picked Up from Hub',
      eventDescription: 'Driver verified and loaded packages at pickup hub.',
    );
  }
}

class StartDeliveryUseCase {
  const StartDeliveryUseCase(this._repository);

  final ShipmentRepository _repository;

  Future<Result<Shipment>> call(String shipmentId) {
    return _transitionWithCheck(
      repository: _repository,
      shipmentId: shipmentId,
      targetStatus: ShipmentStatus.inTransit,
      eventTitle: 'In Transit',
      eventDescription: 'Driver departed pickup hub toward destination.',
    );
  }
}

class MarkOutForDeliveryUseCase {
  const MarkOutForDeliveryUseCase(this._repository);

  final ShipmentRepository _repository;

  Future<Result<Shipment>> call(String shipmentId) {
    return _transitionWithCheck(
      repository: _repository,
      shipmentId: shipmentId,
      targetStatus: ShipmentStatus.outForDelivery,
      eventTitle: 'Out for Delivery',
      eventDescription:
          'Driver arrived in destination zone for final drop-off.',
    );
  }
}

class FailDeliveryUseCase {
  const FailDeliveryUseCase(this._repository);

  final ShipmentRepository _repository;

  Future<Result<Shipment>> call({
    required String shipmentId,
    required String reason,
  }) async {
    final trimmed = reason.trim();
    if (trimmed.isEmpty) {
      return const ResultFailure(
        ValidationFailure('Please provide a reason for the failed delivery.'),
      );
    }

    return _transitionWithCheck(
      repository: _repository,
      shipmentId: shipmentId,
      targetStatus: ShipmentStatus.failed,
      eventTitle: 'Delivery Attempt Failed',
      eventDescription: trimmed,
      failureReason: trimmed,
    );
  }
}

Future<Result<Shipment>> _transitionWithCheck({
  required ShipmentRepository repository,
  required String shipmentId,
  required ShipmentStatus targetStatus,
  required String eventTitle,
  required String eventDescription,
  String? failureReason,
}) async {
  final currentResult = await repository.getShipmentById(shipmentId);
  return currentResult.fold(
    onFailure: ResultFailure.new,
    onSuccess: (shipment) {
      if (!ShipmentStatusRules.canTransition(shipment.status, targetStatus)) {
        return ResultFailure(
          StateTransitionFailure(
            'Cannot move shipment ${shipment.referenceNumber} from '
            '${shipment.status.label} to ${targetStatus.label}.',
          ),
        );
      }
      return repository.transitionStatus(
        shipmentId: shipmentId,
        targetStatus: targetStatus,
        eventTitle: eventTitle,
        eventDescription: eventDescription,
        failureReason: failureReason,
      );
    },
  );
}
