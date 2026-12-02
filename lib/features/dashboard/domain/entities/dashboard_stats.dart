import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_stats.freezed.dart';

/// Aggregated KPI metrics and activity feed for the driver dashboard.
@freezed
abstract class DashboardStats with _$DashboardStats {
  const DashboardStats._();

  const factory DashboardStats({
    required int totalAssigned,
    required int completedCount,
    required int pendingCount,
    required int failedCount,
    required int inProgressCount,
    required int cancelledCount,
    required double completionProgress,
    required List<Shipment> upcomingShipments,
    required List<ShipmentEvent> recentActivities,
  }) = _DashboardStats;

  int get completionPercent => (completionProgress * 100).round();
}
