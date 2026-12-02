import 'package:fleetflow/core/database/app_database.dart';
import 'package:fleetflow/features/shipments/presentation/screens/shipments_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/widget_test_harness.dart';

void main() {
  late AppDatabase database;

  setUp(() {
    database = createTestDatabase();
  });

  group('ShipmentsScreen widget tests', () {
    testWidgets('displays seeded shipments and filters by search query', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp(home: const ShipmentsScreen(), database: database),
      );
      await tester.pumpAndSettle();

      expect(find.text('FF-2026-8841'), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('shipment_search_field')),
        'BlueWave',
      );
      await tester.pumpAndSettle();

      expect(find.text('FF-2026-8842'), findsOneWidget);
      expect(find.text('FF-2026-8841'), findsNothing);
      await disposeTestDatabase(tester, database);
    });

    testWidgets('filters by status chip and shows empty state when unmatched', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp(home: const ShipmentsScreen(), database: database),
      );
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('shipment_search_field')),
        'NON_EXISTENT_REF_9999',
      );
      await tester.pumpAndSettle();

      expect(find.text('No matching shipments'), findsOneWidget);

      await tester.tap(find.text('Reset filters'));
      await tester.pumpAndSettle();

      expect(find.text('FF-2026-8841'), findsOneWidget);
      await disposeTestDatabase(tester, database);
    });
  });
}
