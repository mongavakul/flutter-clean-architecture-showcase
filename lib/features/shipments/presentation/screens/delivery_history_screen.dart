import 'package:fleetflow/core/theme/app_colors.dart';
import 'package:fleetflow/core/utils/date_formatter.dart';
import 'package:fleetflow/core/widgets/fleet_card.dart';
import 'package:fleetflow/core/widgets/state_views.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:fleetflow/features/shipments/presentation/providers/shipments_provider.dart';
import 'package:fleetflow/features/shipments/presentation/widgets/status_badge.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Displays completed, failed, and cancelled deliveries with status and date
/// filtering.
class DeliveryHistoryScreen extends ConsumerWidget {
  const DeliveryHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(deliveryHistoryFilterProvider);
    final historyAsync = ref.watch(deliveryHistoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Delivery History'),
        actions: [
          PopupMenuButton<HistoryDateFilter>(
            key: const Key('history_date_filter_button'),
            tooltip: 'Filter by date',
            icon: const Icon(Icons.date_range_outlined),
            initialValue: filter.dateFilter,
            onSelected: (selected) {
              ref
                  .read(deliveryHistoryFilterProvider.notifier)
                  .setDateFilter(selected);
            },
            itemBuilder: (context) => HistoryDateFilter.values
                .map(
                  (item) => PopupMenuItem<HistoryDateFilter>(
                    value: item,
                    child: Row(
                      children: [
                        Icon(
                          filter.dateFilter == item
                              ? Icons.check_rounded
                              : Icons.radio_button_unchecked_rounded,
                          size: 18,
                          color: filter.dateFilter == item
                              ? AppColors.primary
                              : AppColors.textMuted,
                        ),
                        const SizedBox(width: 8),
                        Text(item.label),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: AppColors.surface,
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                _HistoryFilterChip(
                  label: 'All Outcomes',
                  isSelected: filter.statusFilter == null,
                  onTap: () => ref
                      .read(deliveryHistoryFilterProvider.notifier)
                      .setStatusFilter(null),
                ),
                _HistoryFilterChip(
                  label: 'Delivered',
                  isSelected: filter.statusFilter == ShipmentStatus.delivered,
                  onTap: () => ref
                      .read(deliveryHistoryFilterProvider.notifier)
                      .setStatusFilter(ShipmentStatus.delivered),
                ),
                _HistoryFilterChip(
                  label: 'Failed',
                  isSelected: filter.statusFilter == ShipmentStatus.failed,
                  onTap: () => ref
                      .read(deliveryHistoryFilterProvider.notifier)
                      .setStatusFilter(ShipmentStatus.failed),
                ),
                _HistoryFilterChip(
                  label: 'Cancelled',
                  isSelected: filter.statusFilter == ShipmentStatus.cancelled,
                  onTap: () => ref
                      .read(deliveryHistoryFilterProvider.notifier)
                      .setStatusFilter(ShipmentStatus.cancelled),
                ),
                Chip(
                  avatar: const Icon(Icons.calendar_today_outlined, size: 14),
                  label: Text(
                    filter.dateFilter.label,
                    style: const TextStyle(fontSize: 12),
                  ),
                  backgroundColor: AppColors.surfaceMuted,
                  side: const BorderSide(color: AppColors.border),
                ),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: historyAsync.when(
              loading: () => const LoadingStateView(
                message: 'Loading delivery history...',
              ),
              error: (error, _) => ErrorStateView(message: error.toString()),
              data: (shipments) {
                if (shipments.isEmpty) {
                  return EmptyStateView(
                    icon: Icons.history_rounded,
                    title: 'No History Entries',
                    message: 'No completed or failed deliveries match your active filters.',
                    actionLabel: 'Reset filters',
                    onAction: () => ref
                        .read(deliveryHistoryFilterProvider.notifier)
                        .reset(),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
                  itemCount: shipments.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final shipment = shipments[index];
                    return _HistoryItemCard(
                      shipment: shipment,
                      onTap: () => context.push('/shipments/${shipment.id}'),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryFilterChip extends StatelessWidget {
  const _HistoryFilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onTap(),
      selectedColor: AppColors.primaryContainer,
      backgroundColor: AppColors.surfaceMuted,
      side: BorderSide(
        color: isSelected ? AppColors.primary : AppColors.border,
      ),
      labelStyle: TextStyle(
        fontSize: 12.5,
        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
        color: isSelected ? AppColors.primary : AppColors.textSecondary,
      ),
      showCheckmark: false,
    );
  }
}

class _HistoryItemCard extends StatelessWidget {
  const _HistoryItemCard({required this.shipment, required this.onTap});

  final Shipment shipment;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final outcomeSummary = switch (shipment.status) {
      ShipmentStatus.delivered =>
        shipment.proofOfDelivery != null
            ? 'Signed by ${shipment.proofOfDelivery!.receiverName}'
            : 'Delivery completed',
      ShipmentStatus.failed =>
        shipment.failureReason ?? 'Delivery attempt failed',
      ShipmentStatus.cancelled =>
        shipment.failureReason ?? 'Shipment cancelled',
      _ => shipment.status.label,
    };

    return FleetCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  shipment.referenceNumber,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.navy,
                  ),
                ),
              ),
              ShipmentStatusBadge(status: shipment.status, compact: true),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            shipment.customer.name,
            style: textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            shipment.delivery.address,
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 10),
          const Divider(),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(
                  outcomeSummary,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(
                    color: shipment.status == ShipmentStatus.failed
                        ? AppColors.danger
                        : AppColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                DateFormatter.formatShortDate(shipment.updatedAt),
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
