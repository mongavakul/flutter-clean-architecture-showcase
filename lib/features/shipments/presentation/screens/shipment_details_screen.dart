import 'package:fleetflow/core/theme/app_colors.dart';
import 'package:fleetflow/core/utils/date_formatter.dart';
import 'package:fleetflow/core/widgets/app_snackbar.dart';
import 'package:fleetflow/core/widgets/confirmation_dialog.dart';
import 'package:fleetflow/core/widgets/fleet_card.dart';
import 'package:fleetflow/core/widgets/state_views.dart';
import 'package:fleetflow/features/delivery/presentation/providers/delivery_workflow_provider.dart';
import 'package:fleetflow/features/delivery/presentation/widgets/report_failure_dialog.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:fleetflow/features/shipments/domain/rules/shipment_status_rules.dart';
import 'package:fleetflow/features/shipments/presentation/providers/shipments_provider.dart';
import 'package:fleetflow/features/shipments/presentation/widgets/priority_badge.dart';
import 'package:fleetflow/features/shipments/presentation/widgets/shipment_timeline_widget.dart';
import 'package:fleetflow/features/shipments/presentation/widgets/status_badge.dart';
import 'package:fleetflow/features/tracking/presentation/providers/tracking_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Displays complete shipment metadata, package instructions, timeline, POD
/// summary (if completed), and contextual workflow action buttons.
class ShipmentDetailsScreen extends ConsumerWidget {
  const ShipmentDetailsScreen({required this.shipmentId, super.key});

  final String shipmentId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final shipmentAsync = ref.watch(shipmentByIdStreamProvider(shipmentId));
    final workflowState = ref.watch(deliveryWorkflowProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(shipmentAsync.value?.referenceNumber ?? 'Shipment Details'),
        actions: [
          if (shipmentAsync.value != null)
            IconButton(
              tooltip: 'View on Map',
              icon: const Icon(Icons.map_outlined),
              onPressed: () {
                ref
                    .read(selectedTrackingShipmentIdProvider.notifier)
                    .select(shipmentId);
                context.go('/tracking');
              },
            ),
        ],
      ),
      body: shipmentAsync.when(
        loading: () => const LoadingStateView(message: 'Loading shipment...'),
        error: (error, _) => ErrorStateView(message: error.toString()),
        data: (shipment) {
          if (shipment == null) {
            return const EmptyStateView(
              icon: Icons.search_off_rounded,
              title: 'Shipment Not Found',
              message: 'The requested shipment record could not be located.',
            );
          }

          return _ShipmentDetailsContent(
            shipment: shipment,
            isSubmitting: workflowState.isSubmitting,
          );
        },
      ),
    );
  }
}

class _ShipmentDetailsContent extends ConsumerWidget {
  const _ShipmentDetailsContent({
    required this.shipment,
    required this.isSubmitting,
  });

  final Shipment shipment;
  final bool isSubmitting;

  Future<void> _handleNextAction(
    BuildContext context,
    WidgetRef ref,
    NextWorkflowAction action,
  ) async {
    if (action.requiresProofOfDelivery) {
      context.push('/shipments/${shipment.id}/pod');
      return;
    }

    final confirmed = await showConfirmationDialog(
      context: context,
      title: action.buttonLabel,
      message:
          'Update shipment ${shipment.referenceNumber} status to "${action.targetStatus.label}"?',
      confirmLabel: action.buttonLabel,
    );
    if (!confirmed || !context.mounted) return;

    final result = await ref
        .read(deliveryWorkflowProvider.notifier)
        .advanceWorkflow(shipment);
    if (!context.mounted) return;

    result.fold(
      onSuccess: (updated) {
        AppSnackbar.showSuccess(
          context,
          '${updated.referenceNumber} moved to ${updated.status.label}.',
        );
      },
      onFailure: (failure) {
        AppSnackbar.showError(context, failure.message);
      },
    );
  }

  Future<void> _handleReportFailure(BuildContext context, WidgetRef ref) async {
    final reason = await showReportFailureDialog(context);
    if (reason == null || !context.mounted) return;

    final result = await ref
        .read(deliveryWorkflowProvider.notifier)
        .failDelivery(shipmentId: shipment.id, reason: reason);
    if (!context.mounted) return;

    result.fold(
      onSuccess: (updated) {
        AppSnackbar.showInfo(
          context,
          '${updated.referenceNumber} marked as Failed.',
        );
      },
      onFailure: (failure) {
        AppSnackbar.showError(context, failure.message);
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nextAction = ShipmentStatusRules.nextActionFor(shipment.status);
    final canFail = ShipmentStatusRules.canMarkFailed(shipment.status);
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            children: [
              FleetCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Shipment ID: ${shipment.id.toUpperCase()}',
                                style: textTheme.bodySmall?.copyWith(
                                  color: AppColors.textMuted,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                shipment.referenceNumber,
                                style: textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.navy,
                                ),
                              ),
                            ],
                          ),
                        ),
                        ShipmentPriorityBadge(priority: shipment.priority),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        ShipmentStatusBadge(status: shipment.status),
                        const Spacer(),
                        const Icon(
                          Icons.event_available_rounded,
                          size: 16,
                          color: AppColors.textMuted,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          DateFormatter.formatShortDateTime(
                            shipment.expectedDeliveryAt,
                          ),
                          style: textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    if (shipment.failureReason != null &&
                        shipment.failureReason!.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.dangerContainer,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.report_problem_outlined,
                              size: 18,
                              color: AppColors.danger,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                shipment.failureReason!,
                                style: textTheme.bodySmall?.copyWith(
                                  color: AppColors.danger,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 12),
              FleetCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SectionHeader(
                      icon: Icons.person_outline_rounded,
                      title: 'Customer Details',
                    ),
                    const SizedBox(height: 12),
                    _DetailRow(
                      label: 'Customer',
                      value: shipment.customer.name,
                    ),
                    const SizedBox(height: 8),
                    _DetailRow(label: 'Phone', value: shipment.customer.phone),
                    const SizedBox(height: 8),
                    _DetailRow(label: 'Email', value: shipment.customer.email),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              FleetCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SectionHeader(
                      icon: Icons.route_rounded,
                      title: 'Route & Locations',
                    ),
                    const SizedBox(height: 12),
                    _AddressBlock(
                      icon: Icons.warehouse_outlined,
                      color: AppColors.primary,
                      title: shipment.pickup.hubName ?? 'Pickup Location',
                      address: shipment.pickup.address,
                    ),
                    const Divider(height: 24),
                    _AddressBlock(
                      icon: Icons.location_on_outlined,
                      color: AppColors.success,
                      title: 'Delivery Destination',
                      address: shipment.delivery.address,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _MetricChip(
                          icon: Icons.straighten_rounded,
                          text: '${shipment.distanceKm.toStringAsFixed(1)} km',
                        ),
                        const SizedBox(width: 8),
                        _MetricChip(
                          icon: Icons.timer_outlined,
                          text: '~${shipment.estimatedDurationMinutes} min',
                        ),
                        const Spacer(),
                        TextButton.icon(
                          onPressed: () {
                            ref
                                .read(
                                  selectedTrackingShipmentIdProvider.notifier,
                                )
                                .select(shipment.id);
                            context.go('/tracking');
                          },
                          icon: const Icon(Icons.map_rounded, size: 17),
                          label: const Text('Track Route'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              FleetCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SectionHeader(
                      icon: Icons.inventory_2_outlined,
                      title: 'Package & Instructions',
                    ),
                    const SizedBox(height: 12),
                    _DetailRow(
                      label: 'Contents',
                      value: shipment.packageDescription,
                    ),
                    const SizedBox(height: 8),
                    _DetailRow(
                      label: 'Quantity & Weight',
                      value:
                          '${shipment.packageCount} parcels • ${shipment.packageWeightKg.toStringAsFixed(1)} kg',
                    ),
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceMuted,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Delivery Instructions',
                            style: textTheme.labelMedium?.copyWith(
                              color: AppColors.textMuted,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            shipment.deliveryInstructions,
                            style: textTheme.bodyMedium?.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (shipment.proofOfDelivery != null) ...[
                const SizedBox(height: 12),
                FleetCard(
                  backgroundColor: AppColors.successContainer.withValues(
                    alpha: 0.45,
                  ),
                  borderColor: AppColors.success.withValues(alpha: 0.3),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _SectionHeader(
                        icon: Icons.verified_outlined,
                        title: 'Proof of Delivery',
                        iconColor: AppColors.success,
                      ),
                      const SizedBox(height: 12),
                      _DetailRow(
                        label: 'Received By',
                        value: shipment.proofOfDelivery!.receiverName,
                      ),
                      const SizedBox(height: 6),
                      _DetailRow(
                        label: 'Captured At',
                        value: DateFormatter.formatShortDateTime(
                          shipment.proofOfDelivery!.capturedAt,
                        ),
                      ),
                      if (shipment.proofOfDelivery!.notes.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        _DetailRow(
                          label: 'Notes',
                          value: shipment.proofOfDelivery!.notes,
                        ),
                      ],
                      const SizedBox(height: 6),
                      _DetailRow(
                        label: 'Signature',
                        value: shipment.proofOfDelivery!.hasSignature
                            ? 'Captured on file'
                            : 'Not recorded',
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 12),
              FleetCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _SectionHeader(
                      icon: Icons.timeline_rounded,
                      title: 'Shipment Timeline',
                    ),
                    const SizedBox(height: 14),
                    ShipmentTimelineWidget(events: shipment.timeline),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (nextAction != null || canFail)
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            decoration: const BoxDecoration(
              color: AppColors.surface,
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  if (canFail) ...[
                    Expanded(
                      flex: 2,
                      child: OutlinedButton(
                        key: const Key('report_failure_button'),
                        onPressed: isSubmitting
                            ? null
                            : () => _handleReportFailure(context, ref),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.danger,
                          side: BorderSide(
                            color: AppColors.danger.withValues(alpha: 0.45),
                          ),
                        ),
                        child: const Text('Report Issue'),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                  if (nextAction != null)
                    Expanded(
                      flex: 3,
                      child: FilledButton(
                        key: const Key('primary_workflow_action_button'),
                        onPressed: isSubmitting
                            ? null
                            : () => _handleNextAction(context, ref, nextAction),
                        child: isSubmitting
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : Text(nextAction.buttonLabel),
                      ),
                    ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.icon,
    required this.title,
    this.iconColor = AppColors.navy,
  });

  final IconData icon;
  final String title;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 19, color: iconColor),
        const SizedBox(width: 8),
        Text(
          title,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 112,
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.textMuted,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class _AddressBlock extends StatelessWidget {
  const _AddressBlock({
    required this.icon,
    required this.color,
    required this.title,
    required this.address,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String address;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: color),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                address,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MetricChip extends StatelessWidget {
  const _MetricChip({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.textSecondary),
          const SizedBox(width: 5),
          Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
