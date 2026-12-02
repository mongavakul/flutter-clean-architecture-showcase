import 'package:freezed_annotation/freezed_annotation.dart';

part 'shipment.freezed.dart';

/// All supported lifecycle statuses for a shipment.
enum ShipmentStatus {
  assigned('Assigned'),
  accepted('Accepted'),
  pickedUp('Picked Up'),
  inTransit('In Transit'),
  outForDelivery('Out for Delivery'),
  delivered('Delivered'),
  failed('Failed'),
  cancelled('Cancelled');

  const ShipmentStatus(this.label);

  final String label;

  bool get isTerminal =>
      this == ShipmentStatus.delivered ||
      this == ShipmentStatus.failed ||
      this == ShipmentStatus.cancelled;

  bool get isActive => !isTerminal;

  static ShipmentStatus fromStorage(String value) {
    return ShipmentStatus.values.firstWhere(
      (e) => e.name == value,
      orElse: () => ShipmentStatus.assigned,
    );
  }
}

/// Delivery urgency levels used for sorting and prioritization.
enum ShipmentPriority {
  low('Low', 0),
  medium('Medium', 1),
  high('High', 2),
  urgent('Urgent', 3);

  const ShipmentPriority(this.label, this.weight);

  final String label;
  final int weight;

  static ShipmentPriority fromStorage(String value) {
    return ShipmentPriority.values.firstWhere(
      (e) => e.name == value,
      orElse: () => ShipmentPriority.medium,
    );
  }
}

/// Geographic coordinate & address details for pickup or dropoff.
@freezed
abstract class ShipmentLocation with _$ShipmentLocation {
  const factory ShipmentLocation({
    required String address,
    required double latitude,
    required double longitude,
    String? hubName,
  }) = _ShipmentLocation;
}

/// Customer contact details embedded on a shipment.
@freezed
abstract class CustomerContact with _$CustomerContact {
  const factory CustomerContact({
    required String id,
    required String name,
    required String phone,
    required String email,
  }) = _CustomerContact;
}

/// Immutable timeline checkpoint in a shipment's history.
@freezed
abstract class ShipmentEvent with _$ShipmentEvent {
  const factory ShipmentEvent({
    required String id,
    required String shipmentId,
    required ShipmentStatus status,
    required String title,
    required String description,
    required DateTime timestamp,
    double? latitude,
    double? longitude,
  }) = _ShipmentEvent;
}

/// Summary of captured proof of delivery attached to a completed shipment.
@freezed
abstract class ProofOfDeliverySummary with _$ProofOfDeliverySummary {
  const factory ProofOfDeliverySummary({
    required String id,
    required String receiverName,
    required String notes,
    required DateTime capturedAt,
    String? photoPath,
    @Default(false) bool hasSignature,
  }) = _ProofOfDeliverySummary;
}

/// Core domain entity representing a single logistics delivery assignment.
@freezed
abstract class Shipment with _$Shipment {
  const Shipment._();

  const factory Shipment({
    required String id,
    required String referenceNumber,
    required CustomerContact customer,
    required ShipmentLocation pickup,
    required ShipmentLocation delivery,
    required String packageDescription,
    required double packageWeightKg,
    required int packageCount,
    required String deliveryInstructions,
    required ShipmentPriority priority,
    required ShipmentStatus status,
    required DateTime expectedDeliveryAt,
    required int estimatedDurationMinutes,
    required double distanceKm,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? failureReason,
    @Default(<ShipmentEvent>[]) List<ShipmentEvent> timeline,
    ProofOfDeliverySummary? proofOfDelivery,
  }) = _Shipment;
}
