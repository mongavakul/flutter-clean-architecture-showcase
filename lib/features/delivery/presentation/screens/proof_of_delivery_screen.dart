import 'dart:io';

import 'package:fleetflow/core/theme/app_colors.dart';
import 'package:fleetflow/core/widgets/app_snackbar.dart';
import 'package:fleetflow/core/widgets/confirmation_dialog.dart';
import 'package:fleetflow/core/widgets/fleet_card.dart';
import 'package:fleetflow/core/widgets/state_views.dart';
import 'package:fleetflow/features/delivery/domain/entities/proof_of_delivery.dart';
import 'package:fleetflow/features/delivery/domain/services/photo_attachment_service.dart';
import 'package:fleetflow/features/delivery/presentation/providers/delivery_workflow_provider.dart';
import 'package:fleetflow/features/delivery/presentation/widgets/signature_pad.dart';
import 'package:fleetflow/features/shipments/domain/entities/shipment.dart';
import 'package:fleetflow/features/shipments/presentation/providers/shipments_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Captures customer/receiver confirmation, delivery notes, recipient signature,
/// and optional photo attachment to complete a shipment delivery.
class ProofOfDeliveryScreen extends ConsumerStatefulWidget {
  const ProofOfDeliveryScreen({required this.shipmentId, super.key});

  final String shipmentId;

  @override
  ConsumerState<ProofOfDeliveryScreen> createState() =>
      _ProofOfDeliveryScreenState();
}

class _ProofOfDeliveryScreenState extends ConsumerState<ProofOfDeliveryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _customerNameController = TextEditingController();
  final _receiverNameController = TextEditingController();
  final _notesController = TextEditingController();

  List<List<SignaturePoint>> _signatureStrokes = [];
  String? _photoPath;
  bool _initializedFromShipment = false;

  @override
  void dispose() {
    _customerNameController.dispose();
    _receiverNameController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto(PhotoSourceType source) async {
    final service = ref.read(photoAttachmentServiceProvider);
    final picked = await service.pickPhoto(source);
    if (!mounted) return;
    if (picked != null) {
      setState(() => _photoPath = picked);
      AppSnackbar.showSuccess(context, 'Delivery photo attached.');
    } else {
      AppSnackbar.showInfo(
        context,
        'Camera/gallery unavailable here. You can attach a sample photo instead.',
      );
    }
  }

  Future<void> _attachSamplePhoto() async {
    final service = ref.read(photoAttachmentServiceProvider);
    final path = await service.createSimulatedSamplePhoto(widget.shipmentId);
    if (!mounted) return;
    setState(() => _photoPath = path);
    AppSnackbar.showSuccess(context, 'Sample proof photo attached.');
  }

  Future<void> _submitPod(Shipment shipment) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    if (!_signatureStrokes.any((s) => s.isNotEmpty)) {
      AppSnackbar.showError(
        context,
        'Please capture the recipient signature before submitting.',
      );
      return;
    }

    final confirmed = await showConfirmationDialog(
      context: context,
      title: 'Confirm Delivery Completion',
      message:
          'Submit proof of delivery for ${shipment.referenceNumber} signed by ${_receiverNameController.text.trim()}?',
      confirmLabel: 'Complete Delivery',
    );
    if (!confirmed || !mounted) return;

    final result = await ref
        .read(deliveryWorkflowProvider.notifier)
        .completeDelivery(
          ProofOfDeliveryInput(
            shipmentId: shipment.id,
            customerName: _customerNameController.text.trim(),
            receiverName: _receiverNameController.text.trim(),
            notes: _notesController.text.trim(),
            signatureStrokes: _signatureStrokes,
            photoPath: _photoPath,
          ),
        );

    if (!mounted) return;
    result.fold(
      onSuccess: (updated) {
        AppSnackbar.showSuccess(
          context,
          '${updated.referenceNumber} delivered and Proof of Delivery saved.',
        );
        context.pop();
      },
      onFailure: (failure) {
        AppSnackbar.showError(context, failure.message);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final shipmentAsync = ref.watch(
      shipmentByIdStreamProvider(widget.shipmentId),
    );
    final workflowState = ref.watch(deliveryWorkflowProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Proof of Delivery')),
      body: shipmentAsync.when(
        loading: () => const LoadingStateView(message: 'Loading shipment...'),
        error: (error, _) => ErrorStateView(message: error.toString()),
        data: (shipment) {
          if (shipment == null) {
            return const EmptyStateView(
              icon: Icons.inventory_2_outlined,
              title: 'Shipment Not Found',
              message: 'Cannot capture proof of delivery for unknown shipment.',
            );
          }

          if (!_initializedFromShipment) {
            _customerNameController.text = shipment.customer.name;
            _initializedFromShipment = true;
          }

          return Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
              children: [
                FleetCard(
                  backgroundColor: AppColors.primaryContainer,
                  borderColor: AppColors.primary.withValues(alpha: 0.2),
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.local_shipping_outlined,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              shipment.referenceNumber,
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.navy,
                                  ),
                            ),
                            Text(
                              shipment.delivery.address,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: AppColors.textSecondary),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                FleetCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Recipient Details',
                        style: Theme.of(context).textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        key: const Key('pod_customer_name_field'),
                        controller: _customerNameController,
                        decoration: const InputDecoration(
                          labelText: 'Customer Name',
                          prefixIcon: Icon(Icons.business_outlined),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Customer name is required';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        key: const Key('pod_receiver_name_field'),
                        controller: _receiverNameController,
                        decoration: const InputDecoration(
                          labelText: 'Receiver Full Name',
                          hintText: 'Person signing for the shipment',
                          prefixIcon: Icon(Icons.person_outline_rounded),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Receiver name is required';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        key: const Key('pod_notes_field'),
                        controller: _notesController,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Delivery Notes (optional)',
                          hintText: 'e.g., Left at Loading Dock B, sealed condition verified',
                          alignLabelWithHint: true,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                FleetCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Recipient Signature *',
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w800),
                            ),
                          ),
                          TextButton.icon(
                            key: const Key('clear_signature_button'),
                            onPressed: _signatureStrokes.isEmpty
                                ? null
                                : () => setState(() => _signatureStrokes = []),
                            icon: const Icon(Icons.clear_rounded, size: 16),
                            label: const Text('Clear'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      SignaturePad(
                        strokes: _signatureStrokes,
                        onChanged: (strokes) {
                          setState(() => _signatureStrokes = strokes);
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                FleetCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Photo Attachment (optional)',
                        style: Theme.of(context).textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Attach a drop-off photo from camera or gallery.',
                        style: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(color: AppColors.textSecondary),
                      ),
                      const SizedBox(height: 12),
                      if (_photoPath != null) ...[
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceMuted,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: File(_photoPath!).existsSync()
                                    ? Image.file(
                                        File(_photoPath!),
                                        width: 52,
                                        height: 52,
                                        fit: BoxFit.cover,
                                      )
                                    : Container(
                                        width: 52,
                                        height: 52,
                                        color: AppColors.primaryContainer,
                                        child: const Icon(
                                          Icons.image_outlined,
                                          color: AppColors.primary,
                                        ),
                                      ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  _photoPath!.split('/').last,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(fontWeight: FontWeight.w600),
                                ),
                              ),
                              IconButton(
                                tooltip: 'Remove photo',
                                icon: const Icon(
                                  Icons.delete_outline_rounded,
                                  color: AppColors.danger,
                                ),
                                onPressed: () =>
                                    setState(() => _photoPath = null),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(0, 42),
                            ),
                            onPressed: () => _pickPhoto(PhotoSourceType.camera),
                            icon: const Icon(
                              Icons.photo_camera_outlined,
                              size: 18,
                            ),
                            label: const Text('Camera'),
                          ),
                          OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(0, 42),
                            ),
                            onPressed: () =>
                                _pickPhoto(PhotoSourceType.gallery),
                            icon: const Icon(
                              Icons.photo_library_outlined,
                              size: 18,
                            ),
                            label: const Text('Gallery'),
                          ),
                          TextButton.icon(
                            key: const Key('attach_sample_photo_button'),
                            onPressed: _attachSamplePhoto,
                            icon: const Icon(
                              Icons.attachment_rounded,
                              size: 18,
                            ),
                            label: const Text('Attach Sample'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  key: const Key('submit_pod_button'),
                  onPressed: workflowState.isSubmitting
                      ? null
                      : () => _submitPod(shipment),
                  icon: workflowState.isSubmitting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.check_circle_outline_rounded),
                  label: const Text('Submit Proof of Delivery'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
