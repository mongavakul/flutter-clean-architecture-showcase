// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipment_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ShipmentDto _$ShipmentDtoFromJson(Map<String, dynamic> json) => _ShipmentDto(
  id: json['id'] as String,
  referenceNumber: json['referenceNumber'] as String,
  customerId: json['customerId'] as String,
  customerName: json['customerName'] as String,
  customerPhone: json['customerPhone'] as String,
  customerEmail: json['customerEmail'] as String,
  pickupHubName: json['pickupHubName'] as String,
  pickupAddress: json['pickupAddress'] as String,
  pickupLat: (json['pickupLat'] as num).toDouble(),
  pickupLng: (json['pickupLng'] as num).toDouble(),
  deliveryAddress: json['deliveryAddress'] as String,
  deliveryLat: (json['deliveryLat'] as num).toDouble(),
  deliveryLng: (json['deliveryLng'] as num).toDouble(),
  packageDescription: json['packageDescription'] as String,
  packageWeightKg: (json['packageWeightKg'] as num).toDouble(),
  packageCount: (json['packageCount'] as num).toInt(),
  deliveryInstructions: json['deliveryInstructions'] as String,
  priority: json['priority'] as String,
  status: json['status'] as String,
  expectedDeliveryAt: DateTime.parse(json['expectedDeliveryAt'] as String),
  estimatedDurationMinutes: (json['estimatedDurationMinutes'] as num).toInt(),
  distanceKm: (json['distanceKm'] as num).toDouble(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  failureReason: json['failureReason'] as String?,
);

Map<String, dynamic> _$ShipmentDtoToJson(_ShipmentDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'referenceNumber': instance.referenceNumber,
      'customerId': instance.customerId,
      'customerName': instance.customerName,
      'customerPhone': instance.customerPhone,
      'customerEmail': instance.customerEmail,
      'pickupHubName': instance.pickupHubName,
      'pickupAddress': instance.pickupAddress,
      'pickupLat': instance.pickupLat,
      'pickupLng': instance.pickupLng,
      'deliveryAddress': instance.deliveryAddress,
      'deliveryLat': instance.deliveryLat,
      'deliveryLng': instance.deliveryLng,
      'packageDescription': instance.packageDescription,
      'packageWeightKg': instance.packageWeightKg,
      'packageCount': instance.packageCount,
      'deliveryInstructions': instance.deliveryInstructions,
      'priority': instance.priority,
      'status': instance.status,
      'expectedDeliveryAt': instance.expectedDeliveryAt.toIso8601String(),
      'estimatedDurationMinutes': instance.estimatedDurationMinutes,
      'distanceKm': instance.distanceKm,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'failureReason': instance.failureReason,
    };
