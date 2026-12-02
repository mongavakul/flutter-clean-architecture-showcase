import 'package:fleetflow/core/database/app_database.dart';
import 'package:fleetflow/features/shipments/presentation/screens/shipment_details_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/widget_test_harness.dart';

void main() {
  late AppDatabase database;

  setUp(() {
    database = createTestDatabase();
  });

  group('ShipmentDetailsScreen widget tests', () {
    testWidgets(
      'displays shipment metadata and advances Assigned -> Accepted on confirmation',
      (tester) async {
        // shp-005 is seeded as Assigned
        await tester.pumpWidget(
          buildTestApp(
            home: const ShipmentDetailsScreen(shipmentId: 'shp-005'),
            database: database,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('FF-2026-8845'), findsWidgets);
        expect(find.text('Pacific Coast Architecture'), findsOneWidget);
        expect(find.text('Accept Shipment'), findsOneWidget);

        await tester.tap(
          find.byKey(const Key('primary_workflow_action_button')),
        );
        await tester.pumpAndSettle();

        // Confirmation dialog appears
        expect(
          find.textContaining('Update shipment FF-2026-8845 status'),
          findsOneWidget,
        );
        await tester.tap(
          find.descendant(
            of: find.byType(AlertDialog),
            matching: find.widgetWithText(FilledButton, 'Accept Shipment'),
          ),
        );
        await tester.pumpAndSettle();

        // Button now reflects the next step after Accepted -> Picked Up
        expect(find.text('Mark as Picked Up'), findsOneWidget);
        await disposeTestDatabase(tester, database);
      },
    );
  });
}
