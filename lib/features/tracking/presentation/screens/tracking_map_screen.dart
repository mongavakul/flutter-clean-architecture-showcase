import 'package:fleetflow/core/constants/app_constants.dart';
import 'package:fleetflow/core/theme/app_colors.dart';
import 'package:fleetflow/core/widgets/fleet_card.dart';
import 'package:fleetflow/core/widgets/state_views.dart';
import 'package:fleetflow/features/shipments/presentation/widgets/status_badge.dart';
import 'package:fleetflow/features/tracking/domain/entities/tracking_route.dart';
import 'package:fleetflow/features/tracking/presentation/providers/tracking_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

/// Interactive OpenStreetMap view showing simulated pickup, driver, and delivery
/// coordinates along a local multi-waypoint route.
class TrackingMapScreen extends ConsumerStatefulWidget {
  const TrackingMapScreen({super.key});

  @override
  ConsumerState<TrackingMapScreen> createState() => _TrackingMapScreenState();
}

class _TrackingMapScreenState extends ConsumerState<TrackingMapScreen> {
  final MapController _mapController = MapController();

  void _fitToRoute(TrackingRoute route) {
    final bounds = LatLngBounds.fromPoints(route.waypoints);
    _mapController.fitCamera(
      CameraFit.bounds(
        bounds: bounds,
        padding: const EdgeInsets.fromLTRB(48, 96, 48, 220),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final trackableAsync = ref.watch(trackableShipmentsProvider);
    final routeAsync = ref.watch(activeTrackingRouteProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Route & Map'),
        actions: [
          if (routeAsync.value != null)
            IconButton(
              tooltip: 'Fit route to screen',
              icon: const Icon(Icons.center_focus_strong_outlined),
              onPressed: () => _fitToRoute(routeAsync.value!),
            ),
        ],
      ),
      body: routeAsync.when(
        loading: () => const LoadingStateView(message: 'Loading map route...'),
        error: (error, _) => ErrorStateView(message: error.toString()),
        data: (route) {
          if (route == null) {
            return const EmptyStateView(
              icon: Icons.map_outlined,
              title: 'No Shipments to Track',
              message: 'Assigned or active shipments will appear on the map.',
            );
          }

          final shipments = trackableAsync.value ?? const [];

          return Stack(
            children: [
              FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  initialCenter: route.driverPoint,
                  initialZoom: AppConstants.defaultMapZoom,
                  onMapReady: () => _fitToRoute(route),
                ),
                children: [
                  TileLayer(
                    urlTemplate: AppConstants.osmTileUrl,
                    userAgentPackageName: AppConstants.osmUserAgentPackageName,
                    evictErrorTileStrategy: EvictErrorTileStrategy.dispose,
                  ),
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: route.waypoints,
                        strokeWidth: 4.5,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                  MarkerLayer(
                    markers: [
                      _buildMarker(
                        point: route.pickupPoint,
                        color: AppColors.navy,
                        icon: Icons.warehouse_rounded,
                        label: 'Pickup',
                      ),
                      _buildMarker(
                        point: route.deliveryPoint,
                        color: AppColors.success,
                        icon: Icons.flag_rounded,
                        label: 'Dropoff',
                      ),
                      _buildMarker(
                        point: route.driverPoint,
                        color: AppColors.primary,
                        icon: Icons.local_shipping_rounded,
                        label: 'Driver',
                        isDriver: true,
                      ),
                    ],
                  ),
                ],
              ),
              Positioned(
                top: 12,
                left: 12,
                right: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (shipments.isNotEmpty)
                      SizedBox(
                        height: 38,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: shipments.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 8),
                          itemBuilder: (context, index) {
                            final item = shipments[index];
                            final isSelected = item.id == route.shipment.id;
                            return ChoiceChip(
                              label: Text(item.referenceNumber),
                              selected: isSelected,
                              selectedColor: AppColors.navy,
                              backgroundColor: AppColors.surface,
                              labelStyle: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: isSelected
                                    ? Colors.white
                                    : AppColors.textPrimary,
                              ),
                              showCheckmark: false,
                              onSelected: (_) {
                                ref
                                    .read(
                                      selectedTrackingShipmentIdProvider
                                          .notifier,
                                    )
                                    .select(item.id);
                                final updatedRoute = ref
                                    .read(getTrackingRouteUseCaseProvider)
                                    .call(item);
                                _fitToRoute(updatedRoute);
                              },
                            );
                          },
                        ),
                      ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surface.withValues(alpha: 0.94),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            size: 15,
                            color: AppColors.primary,
                          ),
                          SizedBox(width: 6),
                          Text(
                            'Simulated route coordinates • No live GPS',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 12,
                right: 12,
                bottom: 12,
                child: _RouteSummarySheet(route: route),
              ),
            ],
          );
        },
      ),
    );
  }

  Marker _buildMarker({
    required LatLng point,
    required Color color,
    required IconData icon,
    required String label,
    bool isDriver = false,
  }) {
    return Marker(
      point: point,
      width: 92,
      height: 58,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(isDriver ? 8 : 6),
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(icon, size: isDriver ? 18 : 15, color: Colors.white),
          ),
          const SizedBox(height: 2),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
            decoration: BoxDecoration(
              color: AppColors.surface.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RouteSummarySheet extends StatelessWidget {
  const _RouteSummarySheet({required this.route});

  final TrackingRoute route;

  @override
  Widget build(BuildContext context) {
    final shipment = route.shipment;
    final textTheme = Theme.of(context).textTheme;

    return FleetCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${shipment.referenceNumber} • ${shipment.customer.name}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.navy,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ShipmentStatusBadge(status: shipment.status, compact: true),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            route.stageDescription,
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Pickup: ${shipment.pickup.address}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'Dropoff: ${shipment.delivery.address}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Text(
                '${shipment.distanceKm.toStringAsFixed(1)} km • ~${shipment.estimatedDurationMinutes} min',
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              FilledButton(
                style: FilledButton.styleFrom(
                  minimumSize: const Size(0, 38),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                ),
                onPressed: () => context.push('/shipments/${shipment.id}'),
                child: const Text('Open Shipment'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
