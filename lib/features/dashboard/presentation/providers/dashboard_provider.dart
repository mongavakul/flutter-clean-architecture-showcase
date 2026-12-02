import 'package:fleetflow/features/dashboard/domain/entities/dashboard_stats.dart';
import 'package:fleetflow/features/dashboard/domain/usecases/calculate_dashboard_stats_usecase.dart';
import 'package:fleetflow/features/shipments/presentation/providers/shipments_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final calculateDashboardStatsUseCaseProvider =
    Provider<CalculateDashboardStatsUseCase>((ref) {
      return const CalculateDashboardStatsUseCase();
    });

final dashboardStatsProvider = Provider<AsyncValue<DashboardStats>>((ref) {
  final shipmentsAsync = ref.watch(shipmentsStreamProvider);
  final calculateStats = ref.watch(calculateDashboardStatsUseCaseProvider);
  return shipmentsAsync.whenData(calculateStats.call);
});
