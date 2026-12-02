import 'package:fleetflow/core/theme/app_colors.dart';
import 'package:fleetflow/core/utils/date_formatter.dart';
import 'package:fleetflow/core/widgets/app_snackbar.dart';
import 'package:fleetflow/core/widgets/fleet_card.dart';
import 'package:fleetflow/core/widgets/metric_stat_card.dart';
import 'package:fleetflow/core/widgets/state_views.dart';
import 'package:fleetflow/features/dashboard/domain/entities/dashboard_stats.dart';
import 'package:fleetflow/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:fleetflow/features/profile/domain/entities/driver_profile.dart';
import 'package:fleetflow/features/profile/presentation/providers/profile_provider.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:fleetflow/features/shipments/presentation/widgets/shipment_card.dart';
import 'package:fleetflow/features/shipments/presentation/widgets/status_badge.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Driver operational dashboard displaying KPIs, availability, progress,
/// upcoming assignments, and recent shipment activity.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(driverProfileStreamProvider);
    final statsAsync = ref.watch(dashboardStatsProvider);
    final isOnline = ref.watch(driverAvailabilityProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('FleetFlow Dispatch'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: _AvailabilityPill(
              isOnline: isOnline,
              onChanged: (value) async {
                final failure = await ref
                    .read(driverAvailabilityProvider.notifier)
                    .setOnline(value);
                if (context.mounted) {
                  if (failure != null) {
                    AppSnackbar.showError(context, failure.message);
                  } else {
                    AppSnackbar.showInfo(
                      context,
                      value
                          ? 'You are now Online and visible to dispatch.'
                          : 'You are now Offline.',
                    );
                  }
                }
              },
            ),
          ),
        ],
      ),
      body: statsAsync.when(
        loading: () => const LoadingStateView(message: 'Loading dashboard...'),
        error: (error, _) => ErrorStateView(message: error.toString()),
        data: (stats) => _DashboardBody(
          profile: profileAsync.value,
          isOnline: isOnline,
          stats: stats,
        ),
      ),
    );
  }
}

class _AvailabilityPill extends StatelessWidget {
  const _AvailabilityPill({required this.isOnline, required this.onChanged});

  final bool isOnline;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 10, right: 4),
      decoration: BoxDecoration(
        color: isOnline ? AppColors.successContainer : AppColors.surfaceMuted,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isOnline
              ? AppColors.success.withValues(alpha: 0.3)
              : AppColors.border,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: isOnline ? AppColors.success : AppColors.textMuted,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            isOnline ? 'Online' : 'Offline',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: isOnline ? AppColors.success : AppColors.textSecondary,
            ),
          ),
          const SizedBox(width: 4),
          Switch.adaptive(
            key: const Key('dashboard_availability_switch'),
            value: isOnline,
            onChanged: onChanged,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ],
      ),
    );
  }
}

class _DashboardBody extends StatelessWidget {
  const _DashboardBody({
    required this.profile,
    required this.isOnline,
    required this.stats,
  });

  final DriverProfile? profile;
  final bool isOnline;
  final DashboardStats stats;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final driverName = profile?.name ?? 'Driver';

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      children: [
        _DriverWelcomeBanner(
          driverName: driverName,
          profile: profile,
          isOnline: isOnline,
        ),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 600;
            return GridView.count(
              crossAxisCount: isWide ? 4 : 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: isWide ? 1.45 : 1.38,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                MetricStatCard(
                  label: 'Total Assigned',
                  value: '${stats.totalAssigned}',
                  subtitle: '${stats.inProgressCount} active in route',
                  icon: Icons.inventory_2_outlined,
                  accentColor: AppColors.primary,
                  tintColor: AppColors.primaryContainer,
                  onTap: () => context.go('/shipments'),
                ),
                MetricStatCard(
                  label: 'Completed',
                  value: '${stats.completedCount}',
                  subtitle: '${stats.completionPercent}% success rate',
                  icon: Icons.check_circle_outline_rounded,
                  accentColor: AppColors.success,
                  tintColor: AppColors.successContainer,
                  onTap: () => context.go('/history'),
                ),
                MetricStatCard(
                  label: 'Pending',
                  value: '${stats.pendingCount}',
                  subtitle: 'Awaiting completion',
                  icon: Icons.pending_actions_rounded,
                  accentColor: AppColors.warning,
                  tintColor: AppColors.warningContainer,
                  onTap: () => context.go('/shipments'),
                ),
                MetricStatCard(
                  label: 'Failed',
                  value: '${stats.failedCount}',
                  subtitle: 'Requires review',
                  icon: Icons.warning_amber_rounded,
                  accentColor: AppColors.danger,
                  tintColor: AppColors.dangerContainer,
                  onTap: () => context.go('/history'),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 16),
        FleetCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "Today's Delivery Progress",
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  Text(
                    '${stats.completionPercent}%',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: stats.completionProgress,
                  minHeight: 10,
                  backgroundColor: AppColors.surfaceMuted,
                  color: AppColors.success,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${stats.completedCount} completed out of ${stats.totalAssigned - stats.cancelledCount} active & completed stops.',
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Row(
          children: [
            Expanded(
              child: Text(
                'Upcoming Assignments',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            TextButton(
              onPressed: () => context.go('/shipments'),
              child: const Text('View all'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (stats.upcomingShipments.isEmpty)
          const FleetCard(
            child: EmptyStateView(
              icon: Icons.done_all_rounded,
              title: 'All Caught Up',
              message: 'No active upcoming shipments remaining.',
            ),
          )
        else
          ...stats.upcomingShipments.map(
            (shipment) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ShipmentCard(
                shipment: shipment,
                onTap: () => context.push('/shipments/${shipment.id}'),
              ),
            ),
          ),
        const SizedBox(height: 14),
        Text(
          'Recent Activity',
          style: textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 10),
        FleetCard(
          padding: const EdgeInsets.all(14),
          child: stats.recentActivities.isEmpty
              ? const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('No recent activity yet.'),
                )
              : Column(
                  children: List.generate(stats.recentActivities.length, (i) {
                    final event = stats.recentActivities[i];
                    return Column(
                      children: [
                        _ActivityRow(event: event),
                        if (i < stats.recentActivities.length - 1)
                          const Divider(height: 18),
                      ],
                    );
                  }),
                ),
        ),
      ],
    );
  }
}

class _DriverWelcomeBanner extends StatelessWidget {
  const _DriverWelcomeBanner({
    required this.driverName,
    required this.profile,
    required this.isOnline,
  });

  final String driverName;
  final DriverProfile? profile;
  final bool isOnline;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.navy,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: AppColors.primary,
            child: Text(
              profile?.initials ?? 'MV',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good shift, $driverName',
                  style: textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  profile != null
                      ? '${profile!.vehicleModel} • ${profile!.vehiclePlate}'
                      : 'FleetFlow Driver',
                  style: textTheme.bodySmall?.copyWith(
                    color: Colors.white.withValues(alpha: 0.78),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  isOnline
                      ? 'Ready for dispatch & last-mile updates'
                      : 'Dispatch paused (Offline mode)',
                  style: textTheme.bodySmall?.copyWith(
                    color: isOnline
                        ? AppColors.successContainer
                        : AppColors.warningContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({required this.event});

  final ShipmentEvent event;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      event.title,
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  ShipmentStatusBadge(status: event.status, compact: true),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                event.description,
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                DateFormatter.formatShortDateTime(event.timestamp),
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.textMuted,
                  fontSize: 11.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
