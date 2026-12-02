import 'package:fleetflow/core/database/app_database.dart';
import 'package:fleetflow/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/widget_test_harness.dart';

void main() {
  late AppDatabase database;

  setUp(() {
    database = createTestDatabase();
  });

  group('DashboardScreen widget tests', () {
    testWidgets('renders driver summary, KPI cards, progress, and activity', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp(home: const DashboardScreen(), database: database),
      );
      await tester.pumpAndSettle();

      expect(find.text('FleetFlow Dispatch'), findsOneWidget);
      expect(find.textContaining('Marcus Vance'), findsOneWidget);
      expect(find.text('Total Assigned'), findsOneWidget);
      expect(find.text('Completed'), findsOneWidget);
      expect(find.text('Pending'), findsOneWidget);
      expect(find.text('Failed'), findsOneWidget);
      expect(find.text("Today's Delivery Progress"), findsOneWidget);
      expect(find.text('Upcoming Assignments'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Recent Activity'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Recent Activity'), findsOneWidget);
      await disposeTestDatabase(tester, database);
    });

    testWidgets('toggles online/offline availability switch', (tester) async {
      await tester.pumpWidget(
        buildTestApp(home: const DashboardScreen(), database: database),
      );
      await tester.pumpAndSettle();

      expect(find.text('Online'), findsOneWidget);

      await tester.tap(find.byKey(const Key('dashboard_availability_switch')));
      await tester.pumpAndSettle();

      expect(find.text('Offline'), findsOneWidget);
      expect(find.text('You are now Offline.'), findsOneWidget);
      await disposeTestDatabase(tester, database);
    });
  });
}
