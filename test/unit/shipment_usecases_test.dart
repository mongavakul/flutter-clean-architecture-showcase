import 'package:fleetflow/core/errors/failures.dart';
import 'package:fleetflow/core/errors/result.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:fleetflow/features/shipments/domain/repositories/shipment_repository.dart';
import 'package:fleetflow/features/shipments/domain/usecases/shipment_usecases.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/test_fixtures.dart';

class _MockShipmentRepository extends Mock implements ShipmentRepository {}

void main() {
  late _MockShipmentRepository repository;
  late AcceptShipmentUseCase acceptShipmentUseCase;
  late ConfirmPickupUseCase confirmPickupUseCase;

  setUpAll(() {
    registerFallbackValue(ShipmentStatus.accepted);
  });

  setUp(() {
    repository = _MockShipmentRepository();
    acceptShipmentUseCase = AcceptShipmentUseCase(repository);
    confirmPickupUseCase = ConfirmPickupUseCase(repository);
  });

  group('AcceptShipmentUseCase', () {
    test('transitions an Assigned shipment to Accepted', () async {
      final assigned = buildTestShipment(status: ShipmentStatus.assigned);
      final accepted = buildTestShipment(status: ShipmentStatus.accepted);

      when(() => repository.getShipmentById(assigned.id))
          .thenAnswer((_) async => Success(assigned));
      when(
        () => repository.transitionStatus(
          shipmentId: assigned.id,
          targetStatus: ShipmentStatus.accepted,
          eventTitle: any(named: 'eventTitle'),
          eventDescription: any(named: 'eventDescription'),
          failureReason: any(named: 'failureReason'),
        ),
      ).thenAnswer((_) async => Success(accepted));

      final result = await acceptShipmentUseCase(assigned.id);

      expect(result.isSuccess, isTrue);
      expect(result.dataOrNull?.status, ShipmentStatus.accepted);
      verify(
        () => repository.transitionStatus(
          shipmentId: assigned.id,
          targetStatus: ShipmentStatus.accepted,
          eventTitle: any(named: 'eventTitle'),
          eventDescription: any(named: 'eventDescription'),
          failureReason: null,
        ),
      ).called(1);
    });

    test(
      'fails with StateTransitionFailure when shipment is already Delivered',
      () async {
        final delivered = buildTestShipment(status: ShipmentStatus.delivered);

        when(() => repository.getShipmentById(delivered.id))
            .thenAnswer((_) async => Success(delivered));

        final result = await acceptShipmentUseCase(delivered.id);

        expect(result.isFailure, isTrue);
        expect(result.failureOrNull, isA<StateTransitionFailure>());
        verifyNever(
          () => repository.transitionStatus(
            shipmentId: any(named: 'shipmentId'),
            targetStatus: any(named: 'targetStatus'),
            eventTitle: any(named: 'eventTitle'),
            eventDescription: any(named: 'eventDescription'),
          ),
        );
      },
    );
  });

  group('ConfirmPickupUseCase', () {
    test('transitions an Accepted shipment to Picked Up', () async {
      final accepted = buildTestShipment(status: ShipmentStatus.accepted);
      final pickedUp = buildTestShipment(status: ShipmentStatus.pickedUp);

      when(() => repository.getShipmentById(accepted.id))
          .thenAnswer((_) async => Success(accepted));
      when(
        () => repository.transitionStatus(
          shipmentId: accepted.id,
          targetStatus: ShipmentStatus.pickedUp,
          eventTitle: any(named: 'eventTitle'),
          eventDescription: any(named: 'eventDescription'),
          failureReason: any(named: 'failureReason'),
        ),
      ).thenAnswer((_) async => Success(pickedUp));

      final result = await confirmPickupUseCase(accepted.id);

      expect(result.isSuccess, isTrue);
      expect(result.dataOrNull?.status, ShipmentStatus.pickedUp);
    });

    test(
      'rejects pickup confirmation if shipment has not been accepted yet',
      () async {
        final assigned = buildTestShipment(status: ShipmentStatus.assigned);

        when(() => repository.getShipmentById(assigned.id))
            .thenAnswer((_) async => Success(assigned));

        final result = await confirmPickupUseCase(assigned.id);

        expect(result.isFailure, isTrue);
        expect(result.failureOrNull, isA<StateTransitionFailure>());
      },
    );
  });
}
