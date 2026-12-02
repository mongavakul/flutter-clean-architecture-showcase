import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:fleetflow/features/tracking/domain/entities/tracking_route.dart';
import 'package:latlong2/latlong.dart';

/// Builds a simulated multi-waypoint route and estimates the driver's
/// position along the path based on current shipment lifecycle status.
class GetTrackingRouteUseCase {
  const GetTrackingRouteUseCase();

  TrackingRoute call(Shipment shipment) {
    final pickup = LatLng(shipment.pickup.latitude, shipment.pickup.longitude);
    final delivery = LatLng(
      shipment.delivery.latitude,
      shipment.delivery.longitude,
    );

    // Create a smooth simulated curve with intermediate waypoints so the route
    // looks realistic even when offline or without an external routing API.
    final mid1 = _lerpWithOffset(pickup, delivery, 0.33, 0.008, -0.005);
    final mid2 = _lerpWithOffset(pickup, delivery, 0.66, -0.005, 0.007);
    final waypoints = [pickup, mid1, mid2, delivery];

    final progress = switch (shipment.status) {
      ShipmentStatus.assigned => 0.05,
      ShipmentStatus.accepted => 0.12,
      ShipmentStatus.pickedUp => 0.25,
      ShipmentStatus.inTransit => 0.58,
      ShipmentStatus.outForDelivery => 0.86,
      ShipmentStatus.delivered => 1.0,
      ShipmentStatus.failed => 0.82,
      ShipmentStatus.cancelled => 0.0,
    };

    final driverPoint = _interpolateAlongPolyline(waypoints, progress);

    final stageDescription = switch (shipment.status) {
      ShipmentStatus.assigned => 'Awaiting driver acceptance at dispatch hub',
      ShipmentStatus.accepted => 'Driver en route to pickup hub',
      ShipmentStatus.pickedUp => 'Loaded at pickup hub, ready to depart',
      ShipmentStatus.inTransit =>
        'In transit along simulated Bay Area corridor',
      ShipmentStatus.outForDelivery =>
        'Final-mile approach to customer address',
      ShipmentStatus.delivered => 'Delivered at destination',
      ShipmentStatus.failed => 'Delivery attempt unsuccessful near destination',
      ShipmentStatus.cancelled => 'Shipment cancelled prior to dispatch',
    };

    return TrackingRoute(
      shipment: shipment,
      pickupPoint: pickup,
      deliveryPoint: delivery,
      driverPoint: driverPoint,
      waypoints: waypoints,
      stageDescription: stageDescription,
    );
  }

  LatLng _lerpWithOffset(
    LatLng a,
    LatLng b,
    double t,
    double latOffset,
    double lngOffset,
  ) {
    return LatLng(
      a.latitude + (b.latitude - a.latitude) * t + latOffset,
      a.longitude + (b.longitude - a.longitude) * t + lngOffset,
    );
  }

  LatLng _interpolateAlongPolyline(List<LatLng> points, double t) {
    if (points.isEmpty) return const LatLng(37.7749, -122.4194);
    if (points.length == 1 || t <= 0) return points.first;
    if (t >= 1) return points.last;

    final scaled = t * (points.length - 1);
    final index = scaled.floor().clamp(0, points.length - 2);
    final localT = scaled - index;
    final p1 = points[index];
    final p2 = points[index + 1];
    return LatLng(
      p1.latitude + (p2.latitude - p1.latitude) * localT,
      p1.longitude + (p2.longitude - p1.longitude) * localT,
    );
  }
}
