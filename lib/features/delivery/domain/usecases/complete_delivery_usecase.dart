import 'package:fleetflow/core/errors/failures.dart';
import 'package:fleetflow/core/errors/result.dart';
import 'package:fleetflow/features/delivery/domain/entities/proof_of_delivery.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:fleetflow/features/shipments/domain/repositories/shipment_repository.dart';
import 'package:fleetflow/features/shipments/domain/rules/shipment_status_rules.dart';

/// Validates Proof of Delivery data, verifies workflow state, and completes delivery.
class CompleteDeliveryUseCase {
  const CompleteDeliveryUseCase(this._repository);

  final ShipmentRepository _repository;

  Future<Result<Shipment>> call(ProofOfDeliveryInput input) async {
    if (input.customerName.trim().isEmpty) {
      return const ResultFailure(
        ValidationFailure('Customer name is required.'),
      );
    }
    if (input.receiverName.trim().isEmpty) {
      return const ResultFailure(
        ValidationFailure('Receiver name is required for proof of delivery.'),
      );
    }
    final hasValidStrokes = input.signatureStrokes.any(
      (stroke) => stroke.isNotEmpty,
    );
    if (!hasValidStrokes) {
      return const ResultFailure(
        ValidationFailure('Recipient signature is required before submitting.'),
      );
    }

    final shipmentResult = await _repository.getShipmentById(input.shipmentId);
    return shipmentResult.fold(
      onFailure: ResultFailure.new,
      onSuccess: (shipment) {
        if (!ShipmentStatusRules.canTransition(
          shipment.status,
          ShipmentStatus.delivered,
        )) {
          return ResultFailure(
            StateTransitionFailure(
              'Shipment ${shipment.referenceNumber} must be Out for Delivery '
              'before completing delivery (current: ${shipment.status.label}).',
            ),
          );
        }
        return _repository.completeDelivery(
          input.copyWith(
            customerName: input.customerName.trim(),
            receiverName: input.receiverName.trim(),
            notes: input.notes.trim(),
          ),
        );
      },
    );
  }
}
