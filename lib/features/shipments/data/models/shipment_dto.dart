import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'shipment_dto.freezed.dart';
part 'shipment_dto.g.dart';

/// JSON-serializable remote DTO enabling seamless REST API integration.
@freezed
abstract class ShipmentDto with _$ShipmentDto {
  const ShipmentDto._();

  const factory ShipmentDto({
    required String id,
    required String referenceNumber,
    required String customerId,
    required String customerName,
    required String customerPhone,
    required String customerEmail,
    required String pickupHubName,
    required String pickupAddress,
    required double pickupLat,
    required double pickupLng,
    required String deliveryAddress,
    required double deliveryLat,
    required double deliveryLng,
    required String packageDescription,
    required double packageWeightKg,
    required int packageCount,
    required String deliveryInstructions,
    required String priority,
    required String status,
    required DateTime expectedDeliveryAt,
    required int estimatedDurationMinutes,
    required double distanceKm,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? failureReason,
  }) = _ShipmentDto;

  factory ShipmentDto.fromJson(Map<String, dynamic> json) =>
      _$ShipmentDtoFromJson(json);

  Shipment toDomain({
    List<ShipmentEvent> timeline = const [],
    ProofOfDeliverySummary? proofOfDelivery,
  }) {
    return Shipment(
      id: id,
      referenceNumber: referenceNumber,
      customer: CustomerContact(
        id: customerId,
        name: customerName,
        phone: customerPhone,
        email: customerEmail,
      ),
      pickup: ShipmentLocation(
        hubName: pickupHubName,
        address: pickupAddress,
        latitude: pickupLat,
        longitude: pickupLng,
      ),
      delivery: ShipmentLocation(
        address: deliveryAddress,
        latitude: deliveryLat,
        longitude: deliveryLng,
      ),
      packageDescription: packageDescription,
      packageWeightKg: packageWeightKg,
      packageCount: packageCount,
      deliveryInstructions: deliveryInstructions,
      priority: ShipmentPriority.fromStorage(priority),
      status: ShipmentStatus.fromStorage(status),
      expectedDeliveryAt: expectedDeliveryAt,
      estimatedDurationMinutes: estimatedDurationMinutes,
      distanceKm: distanceKm,
      createdAt: createdAt,
      updatedAt: updatedAt,
      failureReason: failureReason,
      timeline: timeline,
      proofOfDelivery: proofOfDelivery,
    );
  }
}
