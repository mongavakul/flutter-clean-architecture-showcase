import 'package:fleetflow/features/dashboard/domain/usecases/calculate_dashboard_stats_usecase.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_fixtures.dart';

void main() {
  const useCase = CalculateDashboardStatsUseCase();

  group('CalculateDashboardStatsUseCase', () {
    test(
      'calculates totals, progress percentage, and ordered upcoming list',
      () {
        final now = DateTime(2026, 12, 2, 10, 0);
        final shipments = [
          buildTestShipment(
            id: '1',
            status: ShipmentStatus.assigned,
            priority: ShipmentPriority.low,
            expectedDeliveryAt: now.add(const Duration(hours: 1)),
          ),
          buildTestShipment(
            id: '2',
            status: ShipmentStatus.outForDelivery,
            priority: ShipmentPriority.urgent,
            expectedDeliveryAt: now.add(const Duration(hours: 4)),
          ),
          buildTestShipment(
            id: '3',
            status: ShipmentStatus.delivered,
            priority: ShipmentPriority.medium,
          ),
          buildTestShipment(
            id: '4',
            status: ShipmentStatus.delivered,
            priority: ShipmentPriority.high,
          ),
          buildTestShipment(
            id: '5',
            status: ShipmentStatus.failed,
            priority: ShipmentPriority.medium,
          ),
          buildTestShipment(
            id: '6',
            status: ShipmentStatus.cancelled,
            priority: ShipmentPriority.low,
          ),
        ];

        final stats = useCase(shipments);

        expect(stats.totalAssigned, 6);
        expect(stats.completedCount, 2);
        expect(stats.pendingCount, 2); // assigned + outForDelivery
        expect(stats.inProgressCount, 1); // outForDelivery
        expect(stats.failedCount, 1);
        expect(stats.cancelledCount, 1);

        // Actionable = 6 - 1 cancelled = 5; 2 / 5 = 0.40 -> 40%
        expect(stats.completionProgress, closeTo(0.4, 0.001));
        expect(stats.completionPercent, 40);

        // Urgent active shipment comes before Low active shipment
        expect(stats.upcomingShipments.length, 2);
        expect(stats.upcomingShipments.first.id, '2');
        expect(stats.upcomingShipments.last.id, '1');
      },
    );

    test('handles empty shipments safely without division by zero', () {
      final stats = useCase(const []);

      expect(stats.totalAssigned, 0);
      expect(stats.completionProgress, 0.0);
      expect(stats.completionPercent, 0);
      expect(stats.upcomingShipments, isEmpty);
      expect(stats.recentActivities, isEmpty);
    });
  });
}
