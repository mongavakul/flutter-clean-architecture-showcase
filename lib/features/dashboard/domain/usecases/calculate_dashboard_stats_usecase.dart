import 'package:fleetflow/features/dashboard/domain/entities/dashboard_stats.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';

/// Pure business logic for computing driver dashboard KPIs, upcoming jobs,
/// and the chronological activity feed from the assigned shipments.
class CalculateDashboardStatsUseCase {
  const CalculateDashboardStatsUseCase();

  DashboardStats call(List<Shipment> shipments) {
    final totalAssigned = shipments.length;
    var completedCount = 0;
    var failedCount = 0;
    var cancelledCount = 0;
    var pendingCount = 0;
    var inProgressCount = 0;

    for (final shipment in shipments) {
      switch (shipment.status) {
        case ShipmentStatus.delivered:
          completedCount++;
        case ShipmentStatus.failed:
          failedCount++;
        case ShipmentStatus.cancelled:
          cancelledCount++;
        case ShipmentStatus.assigned:
          pendingCount++;
        case ShipmentStatus.accepted:
        case ShipmentStatus.pickedUp:
        case ShipmentStatus.inTransit:
        case ShipmentStatus.outForDelivery:
          inProgressCount++;
          pendingCount++;
      }
    }

    final actionableTotal = totalAssigned - cancelledCount;
    final completionProgress = actionableTotal <= 0
        ? 0.0
        : (completedCount / actionableTotal).clamp(0.0, 1.0);

    final upcoming = shipments.where((s) => s.status.isActive).toList()
      ..sort((a, b) {
        final priorityCompare = b.priority.weight.compareTo(a.priority.weight);
        if (priorityCompare != 0) return priorityCompare;
        return a.expectedDeliveryAt.compareTo(b.expectedDeliveryAt);
      });

    final allEvents = shipments.expand((s) => s.timeline).toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));

    return DashboardStats(
      totalAssigned: totalAssigned,
      completedCount: completedCount,
      pendingCount: pendingCount,
      failedCount: failedCount,
      inProgressCount: inProgressCount,
      cancelledCount: cancelledCount,
      completionProgress: completionProgress,
      upcomingShipments: upcoming.take(5).toList(),
      recentActivities: allEvents.take(6).toList(),
    );
  }
}
