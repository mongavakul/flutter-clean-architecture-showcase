import 'package:fleetflow/core/errors/failures.dart';
import 'package:fleetflow/core/errors/result.dart';
import 'package:fleetflow/features/delivery/domain/entities/proof_of_delivery.dart';
import 'package:fleetflow/features/delivery/domain/usecases/complete_delivery_usecase.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:fleetflow/features/shipments/domain/repositories/shipment_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/test_fixtures.dart';

class _MockShipmentRepository extends Mock implements ShipmentRepository {}

void main() {
  late _MockShipmentRepository repository;
  late CompleteDeliveryUseCase useCase;

  setUpAll(() {
    registerFallbackValue(buildTestPodInput());
  });

  setUp(() {
    repository = _MockShipmentRepository();
    useCase = CompleteDeliveryUseCase(repository);
  });

  group('CompleteDeliveryUseCase', () {
    test('returns ValidationFailure when receiver name is empty', () async {
      final result = await useCase(buildTestPodInput(receiverName: '   '));

      expect(result.isFailure, isTrue);
      expect(result.failureOrNull, isA<ValidationFailure>());
      verifyNever(() => repository.completeDelivery(any()));
    });

    test(
      'returns ValidationFailure when signature strokes are empty',
      () async {
        final result = await useCase(
          buildTestPodInput(signatureStrokes: const []),
        );

        expect(result.isFailure, isTrue);
        expect(result.failureOrNull, isA<ValidationFailure>());
        verifyNever(() => repository.completeDelivery(any()));
      },
    );

    test(
      'returns StateTransitionFailure if shipment is not Out for Delivery',
      () async {
        final inTransit = buildTestShipment(status: ShipmentStatus.inTransit);
        when(() => repository.getShipmentById(inTransit.id))
            .thenAnswer((_) async => Success(inTransit));

        final result = await useCase(
          buildTestPodInput(shipmentId: inTransit.id),
        );

        expect(result.isFailure, isTrue);
        expect(result.failureOrNull, isA<StateTransitionFailure>());
        verifyNever(() => repository.completeDelivery(any()));
      },
    );

    test('completes delivery when POD input is valid and shipment is Out for Delivery', () async {
      final outForDelivery = buildTestShipment(
        status: ShipmentStatus.outForDelivery,
      );
      final delivered = buildTestShipment(status: ShipmentStatus.delivered);

      when(() => repository.getShipmentById(outForDelivery.id))
          .thenAnswer((_) async => Success(outForDelivery));
      when(() => repository.completeDelivery(any()))
          .thenAnswer((_) async => Success(delivered));

      final input = buildTestPodInput(
        shipmentId: outForDelivery.id,
        receiverName: '  Jordan Lee  ',
      );
      final result = await useCase(input);

      expect(result.isSuccess, isTrue);
      expect(result.dataOrNull?.status, ShipmentStatus.delivered);
      verify(
        () => repository.completeDelivery(
          any(
            that: predicate<ProofOfDeliveryInput>(
              (p) => p.receiverName == 'Jordan Lee',
            ),
          ),
        ),
      ).called(1);
    });
  });
}
