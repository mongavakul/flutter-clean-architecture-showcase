import 'package:fleetflow/core/theme/app_colors.dart';
import 'package:fleetflow/core/utils/date_formatter.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:material_ui/material_ui.dart';

/// Displays the chronological lifecycle checkpoints for a shipment.
class ShipmentTimelineWidget extends StatelessWidget {
  const ShipmentTimelineWidget({required this.events, super.key});

  final List<ShipmentEvent> events;

  @override
  Widget build(BuildContext context) {
    if (events.isEmpty) {
      return Text(
        'No timeline events recorded yet.',
        style: Theme.of(context).textTheme.bodyMedium
            ?.copyWith(color: AppColors.textMuted),
      );
    }

    final ordered = events.reversed.toList();

    return Column(
      children: List.generate(ordered.length, (index) {
        final event = ordered[index];
        final isLatest = index == 0;
        final isLastItem = index == ordered.length - 1;
        final dotColor = switch (event.status) {
          ShipmentStatus.delivered => AppColors.success,
          ShipmentStatus.failed => AppColors.danger,
          ShipmentStatus.cancelled => AppColors.neutralBadge,
          _ => isLatest ? AppColors.primary : AppColors.textMuted,
        };

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 24,
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 4),
                      width: isLatest ? 12 : 10,
                      height: isLatest ? 12 : 10,
                      decoration: BoxDecoration(
                        color: dotColor,
                        shape: BoxShape.circle,
                        border: isLatest
                            ? Border.all(
                                color: dotColor.withValues(alpha: 0.25),
                                width: 3,
                              )
                            : null,
                      ),
                    ),
                    if (!isLastItem)
                      Expanded(
                        child: Container(
                          width: 2,
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          color: AppColors.border,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(bottom: isLastItem ? 0 : 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              event.title,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    fontWeight: isLatest
                                        ? FontWeight.w700
                                        : FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                            ),
                          ),
                          Text(
                            DateFormatter.formatShortDateTime(event.timestamp),
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: AppColors.textMuted,
                                  fontSize: 11.5,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        event.description,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
