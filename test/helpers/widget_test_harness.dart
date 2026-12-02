import 'package:drift/native.dart';
import 'package:fleetflow/core/database/app_database.dart';
import 'package:fleetflow/core/di/core_providers.dart';
import 'package:fleetflow/core/theme/app_theme.dart';
import 'package:fleetflow/features/delivery/domain/services/photo_attachment_service.dart';
import 'package:fleetflow/features/delivery/presentation/providers/delivery_workflow_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class FakePhotoAttachmentService implements PhotoAttachmentService {
  @override
  Future<String?> pickPhoto(PhotoSourceType source) async =>
      '/tmp/fake_pod_photo.png';

  @override
  Future<String> createSimulatedSamplePhoto(String shipmentId) async =>
      '/tmp/sample_pod_$shipmentId.png';
}

/// Creates an isolated in-memory database for widget tests.
AppDatabase createTestDatabase() {
  return AppDatabase.forTesting(NativeDatabase.memory());
}

/// Unmounts the widget tree and flushes Drift's zero-duration stream-cleanup
/// timers before closing the database.
Future<void> disposeTestDatabase(
  WidgetTester tester,
  AppDatabase database,
) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(Duration.zero);
  await database.close();
}

/// Wraps a widget under test in [ProviderScope] + [MaterialApp] with
/// FleetFlow's light theme and an isolated in-memory database.
Widget buildTestApp({required Widget home, required AppDatabase database}) {
  return ProviderScope(
    overrides: [
      appDatabaseProvider.overrideWithValue(database),
      photoAttachmentServiceProvider.overrideWithValue(
        FakePhotoAttachmentService(),
      ),
    ],
    child: MaterialApp(theme: AppTheme.lightTheme, home: home),
  );
}
