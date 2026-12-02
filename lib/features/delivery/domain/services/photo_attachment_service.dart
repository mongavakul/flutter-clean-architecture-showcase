/// Source options for attaching a proof-of-delivery photo.
enum PhotoSourceType { camera, gallery }

/// Domain abstraction for capturing or selecting a delivery photo.
abstract interface class PhotoAttachmentService {
  Future<String?> pickPhoto(PhotoSourceType source);

  /// Generates or returns a simulated POD sample attachment path when testing
  /// on devices/simulators without camera hardware.
  Future<String> createSimulatedSamplePhoto(String shipmentId);
}
