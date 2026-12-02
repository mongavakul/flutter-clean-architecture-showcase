import 'package:freezed_annotation/freezed_annotation.dart';

part 'proof_of_delivery.freezed.dart';
part 'proof_of_delivery.g.dart';

/// A single 2D coordinate inside a captured signature stroke.
@freezed
abstract class SignaturePoint with _$SignaturePoint {
  const factory SignaturePoint({required double x, required double y}) =
      _SignaturePoint;

  factory SignaturePoint.fromJson(Map<String, dynamic> json) =>
      _$SignaturePointFromJson(json);
}

/// Input payload submitted by the driver to complete a delivery.
@freezed
abstract class ProofOfDeliveryInput with _$ProofOfDeliveryInput {
  const factory ProofOfDeliveryInput({
    required String shipmentId,
    required String customerName,
    required String receiverName,
    required String notes,
    required List<List<SignaturePoint>> signatureStrokes,
    String? photoPath,
  }) = _ProofOfDeliveryInput;
}

/// Persisted proof of delivery domain entity.
@freezed
abstract class ProofOfDelivery with _$ProofOfDelivery {
  const factory ProofOfDelivery({
    required String id,
    required String shipmentId,
    required String customerName,
    required String receiverName,
    required String notes,
    required List<List<SignaturePoint>> signatureStrokes,
    required DateTime capturedAt,
    String? photoPath,
  }) = _ProofOfDelivery;
}
