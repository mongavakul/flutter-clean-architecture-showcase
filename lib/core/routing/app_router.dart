import 'package:fleetflow/features/authentication/presentation/providers/auth_provider.dart';
import 'package:fleetflow/features/authentication/presentation/screens/login_screen.dart';
import 'package:fleetflow/features/authentication/presentation/screens/splash_screen.dart';
import 'package:fleetflow/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:fleetflow/features/delivery/presentation/screens/proof_of_delivery_screen.dart';
import 'package:fleetflow/features/profile/presentation/screens/profile_screen.dart';
import 'package:fleetflow/features/shipments/presentation/screens/delivery_history_screen.dart';
import 'package:fleetflow/features/shipments/presentation/screens/shipment_details_screen.dart';
import 'package:fleetflow/features/shipments/presentation/screens/shipments_screen.dart';
import 'package:fleetflow/features/tracking/presentation/screens/tracking_map_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Notifier bridge allowing [GoRouter] to re-evaluate auth redirects when
/// [authControllerProvider] changes.
class _RouterAuthRefreshNotifier extends ChangeNotifier {
  _RouterAuthRefreshNotifier(Ref ref) {
    ref.listen<AuthState>(authControllerProvider, (_, _) => notifyListeners());
  }
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = _RouterAuthRefreshNotifier(ref);
  ref.onDispose(refreshNotifier.dispose);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final authState = ref.read(authControllerProvider);
      final location = state.matchedLocation;

      if (!authState.isInitialized) {
        return location == '/splash' ? null : '/splash';
      }

      if (!authState.isAuthenticated) {
        return location == '/login' ? null : '/login';
      }

      if (location == '/splash' || location == '/login') {
        return '/dashboard';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return _DriverNavigationShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/dashboard',
                builder: (context, state) => const DashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/shipments',
                builder: (context, state) => const ShipmentsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/tracking',
                builder: (context, state) => const TrackingMapScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/history',
                builder: (context, state) => const DeliveryHistoryScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/shipments/:id',
        builder: (context, state) {
          final shipmentId = state.pathParameters['id'] ?? '';
          return ShipmentDetailsScreen(shipmentId: shipmentId);
        },
        routes: [
          GoRoute(
            path: 'pod',
            builder: (context, state) {
              final shipmentId = state.pathParameters['id'] ?? '';
              return ProofOfDeliveryScreen(shipmentId: shipmentId);
            },
          ),
        ],
      ),
    ],
  );
});

class _DriverNavigationShell extends StatelessWidget {
  const _DriverNavigationShell({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard_rounded),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.local_shipping_outlined),
            selectedIcon: Icon(Icons.local_shipping_rounded),
            label: 'Shipments',
          ),
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map_rounded),
            label: 'Map',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_outlined),
            selectedIcon: Icon(Icons.history_rounded),
            label: 'History',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
