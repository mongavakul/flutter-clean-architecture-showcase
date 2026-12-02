import 'package:fleetflow/core/theme/app_colors.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:material_ui/material_ui.dart';

/// Compact indicator for shipment delivery priority.
class ShipmentPriorityBadge extends StatelessWidget {
  const ShipmentPriorityBadge({required this.priority, super.key});

  final ShipmentPriority priority;

  @override
  Widget build(BuildContext context) {
    final (color, bg, icon) = switch (priority) {
      ShipmentPriority.urgent => (
        AppColors.danger,
        AppColors.dangerContainer,
        Icons.priority_high_rounded,
      ),
      ShipmentPriority.high => (
        AppColors.warning,
        AppColors.warningContainer,
        Icons.keyboard_double_arrow_up_rounded,
      ),
      ShipmentPriority.medium => (
        AppColors.info,
        AppColors.infoContainer,
        Icons.remove_rounded,
      ),
      ShipmentPriority.low => (
        AppColors.textMuted,
        AppColors.surfaceMuted,
        Icons.keyboard_arrow_down_rounded,
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 3),
          Text(
            priority.label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
