import 'package:drift/native.dart';
import 'package:fleetflow/core/database/app_database.dart';
import 'package:fleetflow/core/errors/failures.dart';
import 'package:fleetflow/features/shipments/data/datasources/shipment_local_datasource.dart';
import 'package:fleetflow/features/shipments/data/datasources/shipment_remote_datasource.dart';
import 'package:fleetflow/features/shipments/data/repositories/shipment_repository_impl.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/test_fixtures.dart';

class _MockShipmentRemoteDataSource extends Mock
    implements ShipmentRemoteDataSource {}

void main() {
  late AppDatabase database;
  late _MockShipmentRemoteDataSource remoteDataSource;
  late ShipmentRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(ShipmentStatus.accepted);
  });

  setUp(() {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    remoteDataSource = _MockShipmentRemoteDataSource();
    when(
      () => remoteDataSource.pushStatusUpdate(
        shipmentId: any(named: 'shipmentId'),
        status: any(named: 'status'),
        failureReason: any(named: 'failureReason'),
      ),
    ).thenAnswer((_) async {});

    repository = ShipmentRepositoryImpl(
      localDataSource: ShipmentLocalDataSource(database),
      remoteDataSource: remoteDataSource,
    );
  });

  tearDown(() async {
    await database.close();
  });

  group('ShipmentRepositoryImpl (with in-memory Drift SQLite)', () {
    test('seeds at least 10 shipments on initial creation', () async {
      final result = await repository.getShipments();

      expect(result.isSuccess, isTrue);
      expect(result.dataOrNull!.length, greaterThanOrEqualTo(10));
    });

    test(
      'persists valid status transition and records timeline event',
      () async {
        // shp-005 is seeded as assigned
        final before = await repository.getShipmentById('shp-005');
        expect(before.dataOrNull?.status, ShipmentStatus.assigned);
        final initialEventCount = before.dataOrNull!.timeline.length;

        final updateResult = await repository.transitionStatus(
          shipmentId: 'shp-005',
          targetStatus: ShipmentStatus.accepted,
          eventTitle: 'Shipment Accepted',
          eventDescription: 'Accepted by driver in test.',
        );

        expect(updateResult.isSuccess, isTrue);
        expect(updateResult.dataOrNull?.status, ShipmentStatus.accepted);
        expect(updateResult.dataOrNull?.timeline.length, initialEventCount + 1);

        final reloaded = await repository.getShipmentById('shp-005');
        expect(reloaded.dataOrNull?.status, ShipmentStatus.accepted);
      },
    );

    test(
      'rejects invalid status transition with StateTransitionFailure',
      () async {
        // shp-005 is assigned; jumping directly to delivered is invalid
        final result = await repository.transitionStatus(
          shipmentId: 'shp-005',
          targetStatus: ShipmentStatus.delivered,
          eventTitle: 'Invalid',
          eventDescription: 'Should not persist.',
        );

        expect(result.isFailure, isTrue);
        expect(result.failureOrNull, isA<StateTransitionFailure>());
      },
    );

    test('saves Proof of Delivery and marks Out for Delivery shipment as Delivered', () async {
      // shp-001 is seeded as outForDelivery
      final podInput = buildTestPodInput(
        shipmentId: 'shp-001',
        receiverName: 'Dr. Nina Patel',
        notes: 'Delivered to lab dock',
      );

      final result = await repository.completeDelivery(podInput);

      expect(result.isSuccess, isTrue);
      expect(result.dataOrNull?.status, ShipmentStatus.delivered);
      expect(
        result.dataOrNull?.proofOfDelivery?.receiverName,
        'Dr. Nina Patel',
      );

      final storedPod = await repository.getProofOfDelivery('shp-001');
      expect(storedPod.dataOrNull?.receiverName, 'Dr. Nina Patel');
      expect(storedPod.dataOrNull?.signatureStrokes, isNotEmpty);
    });
  });
}
