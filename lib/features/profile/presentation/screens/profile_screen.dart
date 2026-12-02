import 'package:fleetflow/core/theme/app_colors.dart';
import 'package:fleetflow/core/widgets/app_snackbar.dart';
import 'package:fleetflow/core/widgets/confirmation_dialog.dart';
import 'package:fleetflow/core/widgets/fleet_card.dart';
import 'package:fleetflow/core/widgets/metric_stat_card.dart';
import 'package:fleetflow/core/widgets/state_views.dart';
import 'package:fleetflow/features/authentication/presentation/providers/auth_provider.dart';
import 'package:fleetflow/features/profile/presentation/providers/profile_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Displays driver identity, vehicle details, delivery performance metrics,
/// availability toggle, and sign-out option.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(driverProfileStreamProvider);
    final isOnline = ref.watch(driverAvailabilityProvider);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Driver Profile')),
      body: profileAsync.when(
        loading: () => const LoadingStateView(message: 'Loading profile...'),
        error: (error, _) => ErrorStateView(message: error.toString()),
        data: (profile) {
          if (profile == null) {
            return const EmptyStateView(
              icon: Icons.person_off_outlined,
              title: 'Profile Unavailable',
              message: 'Driver profile information could not be loaded.',
            );
          }

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
            children: [
              FleetCard(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: AppColors.navy,
                      child: Text(
                        profile.initials,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            profile.name,
                            style: textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Driver ID: ${profile.id}',
                            style: textTheme.bodySmall?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: isOnline
                                  ? AppColors.successContainer
                                  : AppColors.surfaceMuted,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              isOnline
                                  ? 'On Duty • Online'
                                  : 'Off Duty • Offline',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: isOnline
                                    ? AppColors.success
                                    : AppColors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: MetricStatCard(
                      label: 'Total Deliveries',
                      value: '${profile.totalDeliveries}',
                      subtitle: 'All-time assigned',
                      icon: Icons.local_shipping_outlined,
                      accentColor: AppColors.primary,
                      tintColor: AppColors.primaryContainer,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: MetricStatCard(
                      label: 'Completed',
                      value: '${profile.completedDeliveries}',
                      subtitle:
                          '${(profile.completionRate * 100).toStringAsFixed(1)}% success',
                      icon: Icons.verified_outlined,
                      accentColor: AppColors.success,
                      tintColor: AppColors.successContainer,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              FleetCard(
                child: SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'Driver Availability',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    isOnline
                        ? 'Available to receive new shipment assignments'
                        : 'Paused from receiving new dispatches',
                  ),
                  value: isOnline,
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
                              ? 'Availability set to Online.'
                              : 'Availability set to Offline.',
                        );
                      }
                    }
                  },
                ),
              ),
              const SizedBox(height: 14),
              FleetCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Contact Information',
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _InfoTile(
                      icon: Icons.email_outlined,
                      label: 'Email',
                      value: profile.email,
                    ),
                    const Divider(height: 20),
                    _InfoTile(
                      icon: Icons.phone_outlined,
                      label: 'Phone',
                      value: profile.phone,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              FleetCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Vehicle & Compliance',
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _InfoTile(
                      icon: Icons.directions_car_outlined,
                      label: 'Vehicle Model',
                      value: profile.vehicleModel,
                    ),
                    const Divider(height: 20),
                    _InfoTile(
                      icon: Icons.confirmation_number_outlined,
                      label: 'License Plate',
                      value: profile.vehiclePlate,
                    ),
                    const Divider(height: 20),
                    _InfoTile(
                      icon: Icons.badge_outlined,
                      label: 'Driver License',
                      value: profile.licenseNumber,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              OutlinedButton.icon(
                key: const Key('logout_button'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.danger,
                  side: BorderSide(
                    color: AppColors.danger.withValues(alpha: 0.4),
                  ),
                ),
                onPressed: () async {
                  final confirmed = await showConfirmationDialog(
                    context: context,
                    title: 'Sign Out',
                    message: 'Are you sure you want to sign out of FleetFlow on this device?',
                    confirmLabel: 'Sign Out',
                    isDestructive: true,
                  );
                  if (!confirmed) return;
                  await ref.read(authControllerProvider.notifier).logout();
                },
                icon: const Icon(Icons.logout_rounded),
                label: const Text('Sign Out'),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 19, color: AppColors.textMuted),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
