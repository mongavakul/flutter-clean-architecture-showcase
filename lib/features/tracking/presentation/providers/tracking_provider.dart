import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:fleetflow/features/shipments/presentation/providers/shipments_provider.dart';
import 'package:fleetflow/features/tracking/domain/entities/tracking_route.dart';
import 'package:fleetflow/features/tracking/domain/usecases/get_tracking_route_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final getTrackingRouteUseCaseProvider = Provider<GetTrackingRouteUseCase>((
  ref,
) {
  return const GetTrackingRouteUseCase();
});

class SelectedTrackingShipmentIdNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void select(String? shipmentId) {
    state = shipmentId;
  }
}

final selectedTrackingShipmentIdProvider =
    NotifierProvider<SelectedTrackingShipmentIdNotifier, String?>(
      SelectedTrackingShipmentIdNotifier.new,
    );

final trackableShipmentsProvider = Provider<AsyncValue<List<Shipment>>>((ref) {
  final shipmentsAsync = ref.watch(shipmentsStreamProvider);
  return shipmentsAsync.whenData((shipments) {
    final active = shipments.where((s) => s.status.isActive).toList();
    return active.isNotEmpty ? active : shipments;
  });
});

final activeTrackingRouteProvider = Provider<AsyncValue<TrackingRoute?>>((ref) {
  final trackableAsync = ref.watch(trackableShipmentsProvider);
  final selectedId = ref.watch(selectedTrackingShipmentIdProvider);
  final buildRoute = ref.watch(getTrackingRouteUseCaseProvider);

  return trackableAsync.whenData((shipments) {
    if (shipments.isEmpty) return null;
    final target = selectedId == null
        ? shipments.first
        : shipments.firstWhere(
            (s) => s.id == selectedId,
            orElse: () => shipments.first,
          );
    return buildRoute(target);
  });
});
