import 'package:fleetflow/core/network/dio_client.dart';
import 'package:fleetflow/features/shipments/data/models/shipment_dto.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';

/// Remote API contract for shipment synchronization.
/// In this offline-first POC, [SimulatedShipmentRemoteDataSource] acts as a
/// no-op/passthrough stub while preserving the Dio integration boundary.
abstract interface class ShipmentRemoteDataSource {
  Future<List<ShipmentDto>> fetchAssignedShipments();

  Future<void> pushStatusUpdate({
    required String shipmentId,
    required ShipmentStatus status,
    String? failureReason,
  });
}

class SimulatedShipmentRemoteDataSource implements ShipmentRemoteDataSource {
  SimulatedShipmentRemoteDataSource(this._apiClient);

  // Retained for straightforward swap to live REST endpoints.
  // ignore: unused_field
  final ApiClient _apiClient;

  @override
  Future<List<ShipmentDto>> fetchAssignedShipments() async {
    return const [];
  }

  @override
  Future<void> pushStatusUpdate({
    required String shipmentId,
    required ShipmentStatus status,
    String? failureReason,
  }) async {
    // Simulated sync succeeds immediately in offline POC mode.
  }
}
