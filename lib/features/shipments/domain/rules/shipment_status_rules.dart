import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';

/// Describes the next primary workflow step for an active shipment.
class NextWorkflowAction {
  const NextWorkflowAction({
    required this.targetStatus,
    required this.buttonLabel,
    required this.eventTitle,
    required this.eventDescription,
    this.requiresProofOfDelivery = false,
  });

  final ShipmentStatus targetStatus;
  final String buttonLabel;
  final String eventTitle;
  final String eventDescription;
  final bool requiresProofOfDelivery;
}

/// Pure domain rules governing valid shipment status transitions.
abstract final class ShipmentStatusRules {
  static const Map<ShipmentStatus, Set<ShipmentStatus>> _allowedTransitions = {
    ShipmentStatus.assigned: {
      ShipmentStatus.accepted,
      ShipmentStatus.cancelled,
    },
    ShipmentStatus.accepted: {
      ShipmentStatus.pickedUp,
      ShipmentStatus.failed,
      ShipmentStatus.cancelled,
    },
    ShipmentStatus.pickedUp: {ShipmentStatus.inTransit, ShipmentStatus.failed},
    ShipmentStatus.inTransit: {
      ShipmentStatus.outForDelivery,
      ShipmentStatus.failed,
    },
    ShipmentStatus.outForDelivery: {
      ShipmentStatus.delivered,
      ShipmentStatus.failed,
    },
    ShipmentStatus.delivered: {},
    ShipmentStatus.failed: {},
    ShipmentStatus.cancelled: {},
  };

  /// Returns true when transitioning from [current] to [next] is permitted.
  static bool canTransition(ShipmentStatus current, ShipmentStatus next) {
    return _allowedTransitions[current]?.contains(next) ?? false;
  }

  /// Returns true if the driver can report a failed delivery attempt from [status].
  static bool canMarkFailed(ShipmentStatus status) {
    return canTransition(status, ShipmentStatus.failed);
  }

  /// Returns the primary next action in the driver workflow, or null if terminal.
  static NextWorkflowAction? nextActionFor(ShipmentStatus status) {
    return switch (status) {
      ShipmentStatus.assigned => const NextWorkflowAction(
        targetStatus: ShipmentStatus.accepted,
        buttonLabel: 'Accept Shipment',
        eventTitle: 'Shipment Accepted',
        eventDescription: 'Driver accepted shipment assignment.',
      ),
      ShipmentStatus.accepted => const NextWorkflowAction(
        targetStatus: ShipmentStatus.pickedUp,
        buttonLabel: 'Mark as Picked Up',
        eventTitle: 'Picked Up from Hub',
        eventDescription: 'Driver verified and loaded packages at pickup hub.',
      ),
      ShipmentStatus.pickedUp => const NextWorkflowAction(
        targetStatus: ShipmentStatus.inTransit,
        buttonLabel: 'Start Delivery',
        eventTitle: 'In Transit',
        eventDescription: 'Driver departed pickup hub toward destination.',
      ),
      ShipmentStatus.inTransit => const NextWorkflowAction(
        targetStatus: ShipmentStatus.outForDelivery,
        buttonLabel: 'Mark Out for Delivery',
        eventTitle: 'Out for Delivery',
        eventDescription:
            'Driver arrived in destination zone for final drop-off.',
      ),
      ShipmentStatus.outForDelivery => const NextWorkflowAction(
        targetStatus: ShipmentStatus.delivered,
        buttonLabel: 'Complete Delivery',
        eventTitle: 'Delivered & POD Captured',
        eventDescription: 'Shipment delivered and proof of delivery recorded.',
        requiresProofOfDelivery: true,
      ),
      ShipmentStatus.delivered ||
      ShipmentStatus.failed ||
      ShipmentStatus.cancelled => null,
    };
  }
}
