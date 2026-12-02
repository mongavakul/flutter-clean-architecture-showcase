import 'package:fleetflow/core/theme/app_colors.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:material_ui/material_ui.dart';

/// Visually distinct pill badge representing a [ShipmentStatus].
class ShipmentStatusBadge extends StatelessWidget {
  const ShipmentStatusBadge({
    required this.status,
    super.key,
    this.compact = false,
  });

  final ShipmentStatus status;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final style = _styleFor(status);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 4 : 5,
      ),
      decoration: BoxDecoration(
        color: style.background,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: style.foreground.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: style.foreground,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            status.label,
            style: TextStyle(
              fontSize: compact ? 11.5 : 12,
              fontWeight: FontWeight.w700,
              color: style.foreground,
            ),
          ),
        ],
      ),
    );
  }

  static ({Color foreground, Color background}) _styleFor(
    ShipmentStatus status,
  ) {
    return switch (status) {
      ShipmentStatus.assigned => (
        foreground: AppColors.warning,
        background: AppColors.warningContainer,
      ),
      ShipmentStatus.accepted => (
        foreground: AppColors.info,
        background: AppColors.infoContainer,
      ),
      ShipmentStatus.pickedUp => (
        foreground: AppColors.purple,
        background: AppColors.purpleContainer,
      ),
      ShipmentStatus.inTransit => (
        foreground: AppColors.primary,
        background: AppColors.primaryContainer,
      ),
      ShipmentStatus.outForDelivery => (
        foreground: AppColors.warning,
        background: AppColors.warningContainer,
      ),
      ShipmentStatus.delivered => (
        foreground: AppColors.success,
        background: AppColors.successContainer,
      ),
      ShipmentStatus.failed => (
        foreground: AppColors.danger,
        background: AppColors.dangerContainer,
      ),
      ShipmentStatus.cancelled => (
        foreground: AppColors.neutralBadge,
        background: AppColors.neutralBadgeContainer,
      ),
    };
  }
}
