import 'package:fleetflow/core/constants/app_constants.dart';
import 'package:fleetflow/core/routing/app_router.dart';
import 'package:fleetflow/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: FleetFlowApp()));
}

/// Root FleetFlow driver mobile application widget.
class FleetFlowApp extends ConsumerWidget {
  const FleetFlowApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: router,
    );
  }
}
