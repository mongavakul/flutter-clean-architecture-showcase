import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:latlong2/latlong.dart';

part 'tracking_route.freezed.dart';

/// Simulated map route and markers for a shipment.
@freezed
abstract class TrackingRoute with _$TrackingRoute {
  const factory TrackingRoute({
    required Shipment shipment,
    required LatLng pickupPoint,
    required LatLng deliveryPoint,
    required LatLng driverPoint,
    required List<LatLng> waypoints,
    required String stageDescription,
  }) = _TrackingRoute;
}
