import 'package:fleetflow/core/database/app_database.dart';
import 'package:fleetflow/core/di/core_providers.dart';
import 'package:fleetflow/core/routing/app_router.dart';
import 'package:fleetflow/core/theme/app_theme.dart';
import 'package:fleetflow/features/delivery/presentation/providers/delivery_workflow_provider.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:fleetflow/features/shipments/presentation/providers/shipments_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/widget_test_harness.dart';

void main() {
  late AppDatabase database;

  setUp(() {
    database = createTestDatabase();
  });

  testWidgets(
    'complete delivery flow navigates from Details -> POD, captures signature, and persists Delivered status',
    (tester) async {
      final container = ProviderContainer(
        overrides: [
          appDatabaseProvider.overrideWithValue(database),
          photoAttachmentServiceProvider.overrideWithValue(
            FakePhotoAttachmentService(),
          ),
        ],
      );
      addTearDown(container.dispose);

      // Sign in demo driver and navigate to Out for Delivery shipment shp-001
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: Consumer(
            builder: (context, ref, _) {
              final router = ref.watch(appRouterProvider);
              return MaterialApp.router(
                theme: AppTheme.lightTheme,
                routerConfig: router,
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.byKey(const Key('demo_login_button')));
      await tester.tap(find.byKey(const Key('demo_login_button')));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();

      // Open shp-001 (Out for Delivery) from Dashboard upcoming assignments
      await tester.scrollUntilVisible(
        find.text('FF-2026-8841'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(find.text('FF-2026-8841'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('FF-2026-8841'));
      await tester.pumpAndSettle();

      expect(find.text('Complete Delivery'), findsOneWidget);
      await tester.tap(find.byKey(const Key('primary_workflow_action_button')));
      await tester.pumpAndSettle();

      expect(find.text('Proof of Delivery'), findsOneWidget);

      // Enter receiver name & notes
      await tester.enterText(
        find.byKey(const Key('pod_receiver_name_field')),
        'Dr. Samuel Chen',
      );
      await tester.enterText(
        find.byKey(const Key('pod_notes_field')),
        'Handed over at Loading Dock B',
      );

      // Draw a signature stroke on SignaturePad
      final padFinder = find.byKey(const Key('signature_pad_canvas'));
      await tester.ensureVisible(padFinder);
      await tester.pumpAndSettle();
      final center = tester.getCenter(padFinder);
      final gesture = await tester.startGesture(center - const Offset(40, 10));
      await gesture.moveBy(const Offset(80, 20));
      await gesture.up();
      await tester.pumpAndSettle();

      // Attach sample photo
      final samplePhotoBtn = find.byKey(
        const Key('attach_sample_photo_button'),
      );
      await tester.scrollUntilVisible(
        samplePhotoBtn,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(samplePhotoBtn);
      await tester.pumpAndSettle();
      // Let floating snackbar auto-dismiss before tapping bottom submit button
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();

      // Submit POD
      final submitBtn = find.byKey(const Key('submit_pod_button'));
      await tester.scrollUntilVisible(
        submitBtn,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(submitBtn);
      await tester.pumpAndSettle();

      // Confirm delivery completion dialog
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.widgetWithText(FilledButton, 'Complete Delivery'),
        ),
      );
      await tester.pumpAndSettle();

      // Back on ShipmentDetailsScreen showing Delivered + Proof of Delivery section
      expect(find.text('Delivered'), findsWidgets);
      await tester.scrollUntilVisible(
        find.text('Dr. Samuel Chen'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Dr. Samuel Chen'), findsOneWidget);

      final persisted = await container
          .read(shipmentRepositoryProvider)
          .getShipmentById('shp-001');
      expect(persisted.dataOrNull?.status, ShipmentStatus.delivered);
      expect(
        persisted.dataOrNull?.proofOfDelivery?.receiverName,
        'Dr. Samuel Chen',
      );

      await disposeTestDatabase(tester, database);
    },
  );
}
