import 'package:fleetflow/core/errors/result.dart';
import 'package:fleetflow/features/delivery/data/services/image_picker_photo_service.dart';
import 'package:fleetflow/features/delivery/domain/entities/proof_of_delivery.dart';
import 'package:fleetflow/features/delivery/domain/services/photo_attachment_service.dart';
import 'package:fleetflow/features/delivery/domain/usecases/complete_delivery_usecase.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:fleetflow/features/shipments/presentation/providers/shipments_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final photoAttachmentServiceProvider = Provider<PhotoAttachmentService>((ref) {
  return ImagePickerPhotoService();
});

final completeDeliveryUseCaseProvider = Provider<CompleteDeliveryUseCase>((
  ref,
) {
  return CompleteDeliveryUseCase(ref.watch(shipmentRepositoryProvider));
});

@immutable
class DeliveryWorkflowState {
  const DeliveryWorkflowState({this.isSubmitting = false, this.errorMessage});

  final bool isSubmitting;
  final String? errorMessage;

  DeliveryWorkflowState copyWith({
    bool? isSubmitting,
    String? errorMessage,
    bool clearError = false,
  }) {
    return DeliveryWorkflowState(
      isSubmitting: isSubmitting ?? this.isSubmitting,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class DeliveryWorkflowController extends Notifier<DeliveryWorkflowState> {
  @override
  DeliveryWorkflowState build() => const DeliveryWorkflowState();

  Future<Result<Shipment>> advanceWorkflow(Shipment shipment) async {
    state = state.copyWith(isSubmitting: true, clearError: true);

    final Result<Shipment> result = switch (shipment.status) {
      ShipmentStatus.assigned =>
        await ref.read(acceptShipmentUseCaseProvider).call(shipment.id),
      ShipmentStatus.accepted =>
        await ref.read(confirmPickupUseCaseProvider).call(shipment.id),
      ShipmentStatus.pickedUp =>
        await ref.read(startDeliveryUseCaseProvider).call(shipment.id),
      ShipmentStatus.inTransit =>
        await ref.read(markOutForDeliveryUseCaseProvider).call(shipment.id),
      _ =>
        await ref.read(shipmentRepositoryProvider).getShipmentById(shipment.id),
    };

    return _finish(result);
  }

  Future<Result<Shipment>> failDelivery({
    required String shipmentId,
    required String reason,
  }) async {
    state = state.copyWith(isSubmitting: true, clearError: true);
    final result = await ref
        .read(failDeliveryUseCaseProvider)
        .call(shipmentId: shipmentId, reason: reason);
    return _finish(result);
  }

  Future<Result<Shipment>> completeDelivery(ProofOfDeliveryInput input) async {
    state = state.copyWith(isSubmitting: true, clearError: true);
    final result = await ref.read(completeDeliveryUseCaseProvider).call(input);
    return _finish(result);
  }

  Result<Shipment> _finish(Result<Shipment> result) {
    result.fold(
      onSuccess: (_) {
        state = state.copyWith(isSubmitting: false, clearError: true);
      },
      onFailure: (failure) {
        state = state.copyWith(
          isSubmitting: false,
          errorMessage: failure.message,
        );
      },
    );
    return result;
  }
}

final deliveryWorkflowProvider =
    NotifierProvider<DeliveryWorkflowController, DeliveryWorkflowState>(
      DeliveryWorkflowController.new,
    );
