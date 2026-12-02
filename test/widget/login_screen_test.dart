import 'package:fleetflow/core/database/app_database.dart';
import 'package:fleetflow/features/authentication/presentation/screens/login_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/widget_test_harness.dart';

void main() {
  late AppDatabase database;

  setUp(() {
    database = createTestDatabase();
  });

  group('LoginScreen widget tests', () {
    testWidgets('validates empty email and password fields on submit', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp(home: const LoginScreen(), database: database),
      );
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.byKey(const Key('sign_in_button')));
      await tester.tap(find.byKey(const Key('sign_in_button')));
      await tester.pumpAndSettle();

      expect(find.text('Email is required'), findsOneWidget);
      expect(find.text('Password is required'), findsOneWidget);
      await disposeTestDatabase(tester, database);
    });

    testWidgets('toggles password visibility and remember me checkbox', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp(home: const LoginScreen(), database: database),
      );
      await tester.pumpAndSettle();

      final toggleButton = find.byKey(const Key('toggle_password_visibility'));
      expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);

      await tester.tap(toggleButton);
      await tester.pump();
      expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);

      final checkboxFinder = find.byKey(const Key('remember_me_checkbox'));
      expect(tester.widget<Checkbox>(checkboxFinder).value, isTrue);

      await tester.tap(checkboxFinder);
      await tester.pump();
      expect(tester.widget<Checkbox>(checkboxFinder).value, isFalse);
      await disposeTestDatabase(tester, database);
    });

    testWidgets('fills demo credentials and signs in with demo login button', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp(home: const LoginScreen(), database: database),
      );
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.byKey(const Key('demo_login_button')));
      await tester.tap(find.byKey(const Key('demo_login_button')));
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();

      final emailField = tester.widget<TextFormField>(
        find.byKey(const Key('login_email_field')),
      );
      expect(emailField.controller?.text, 'driver@fleetflow.io');
      await disposeTestDatabase(tester, database);
    });
  });
}
