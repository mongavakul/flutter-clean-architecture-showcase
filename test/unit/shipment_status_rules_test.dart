import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:fleetflow/features/shipments/domain/rules/shipment_status_rules.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ShipmentStatusRules', () {
    test('allows full forward happy-path delivery workflow transitions', () {
      expect(
        ShipmentStatusRules.canTransition(
          ShipmentStatus.assigned,
          ShipmentStatus.accepted,
        ),
        isTrue,
      );
      expect(
        ShipmentStatusRules.canTransition(
          ShipmentStatus.accepted,
          ShipmentStatus.pickedUp,
        ),
        isTrue,
      );
      expect(
        ShipmentStatusRules.canTransition(
          ShipmentStatus.pickedUp,
          ShipmentStatus.inTransit,
        ),
        isTrue,
      );
      expect(
        ShipmentStatusRules.canTransition(
          ShipmentStatus.inTransit,
          ShipmentStatus.outForDelivery,
        ),
        isTrue,
      );
      expect(
        ShipmentStatusRules.canTransition(
          ShipmentStatus.outForDelivery,
          ShipmentStatus.delivered,
        ),
        isTrue,
      );
    });

    test('blocks skipping steps or transitioning out of terminal states', () {
      expect(
        ShipmentStatusRules.canTransition(
          ShipmentStatus.assigned,
          ShipmentStatus.delivered,
        ),
        isFalse,
      );
      expect(
        ShipmentStatusRules.canTransition(
          ShipmentStatus.accepted,
          ShipmentStatus.inTransit,
        ),
        isFalse,
      );
      expect(
        ShipmentStatusRules.canTransition(
          ShipmentStatus.delivered,
          ShipmentStatus.failed,
        ),
        isFalse,
      );
      expect(
        ShipmentStatusRules.canTransition(
          ShipmentStatus.failed,
          ShipmentStatus.accepted,
        ),
        isFalse,
      );
      expect(
        ShipmentStatusRules.canTransition(
          ShipmentStatus.cancelled,
          ShipmentStatus.assigned,
        ),
        isFalse,
      );
    });

    test('permits failing active in-progress shipments', () {
      expect(
        ShipmentStatusRules.canMarkFailed(ShipmentStatus.accepted),
        isTrue,
      );
      expect(
        ShipmentStatusRules.canMarkFailed(ShipmentStatus.pickedUp),
        isTrue,
      );
      expect(
        ShipmentStatusRules.canMarkFailed(ShipmentStatus.inTransit),
        isTrue,
      );
      expect(
        ShipmentStatusRules.canMarkFailed(ShipmentStatus.outForDelivery),
        isTrue,
      );
      expect(
        ShipmentStatusRules.canMarkFailed(ShipmentStatus.delivered),
        isFalse,
      );
    });

    test('returns expected next workflow action labels and POD flag', () {
      expect(
        ShipmentStatusRules.nextActionFor(ShipmentStatus.assigned)?.buttonLabel,
        'Accept Shipment',
      );
      expect(
        ShipmentStatusRules.nextActionFor(ShipmentStatus.accepted)?.buttonLabel,
        'Mark as Picked Up',
      );
      expect(
        ShipmentStatusRules.nextActionFor(ShipmentStatus.pickedUp)?.buttonLabel,
        'Start Delivery',
      );
      expect(
        ShipmentStatusRules.nextActionFor(ShipmentStatus.inTransit)
            ?.buttonLabel,
        'Mark Out for Delivery',
      );

      final completeAction = ShipmentStatusRules.nextActionFor(
        ShipmentStatus.outForDelivery,
      );
      expect(completeAction?.buttonLabel, 'Complete Delivery');
      expect(completeAction?.requiresProofOfDelivery, isTrue);

      expect(
        ShipmentStatusRules.nextActionFor(ShipmentStatus.delivered),
        isNull,
      );
    });
  });
}
