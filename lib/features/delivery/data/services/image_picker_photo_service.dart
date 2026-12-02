import 'dart:io';

import 'package:fleetflow/features/delivery/domain/services/photo_attachment_service.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class ImagePickerPhotoService implements PhotoAttachmentService {
  ImagePickerPhotoService({ImagePicker? picker})
    : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  @override
  Future<String?> pickPhoto(PhotoSourceType source) async {
    try {
      final imageSource = switch (source) {
        PhotoSourceType.camera => ImageSource.camera,
        PhotoSourceType.gallery => ImageSource.gallery,
      };
      final picked = await _picker.pickImage(
        source: imageSource,
        imageQuality: 80,
        maxWidth: 1280,
      );
      return picked?.path;
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }

  @override
  Future<String> createSimulatedSamplePhoto(String shipmentId) async {
    final dir = await getTemporaryDirectory();
    final file = File(p.join(dir.path, 'pod_sample_$shipmentId.png'));
    if (!file.existsSync()) {
      // Minimal valid 1x1 PNG bytes used as a safe offline sample placeholder.
      const samplePng = <int>[
        0x89,
        0x50,
        0x4E,
        0x47,
        0x0D,
        0x0A,
        0x1A,
        0x0A,
        0x00,
        0x00,
        0x00,
        0x0D,
        0x49,
        0x48,
        0x44,
        0x52,
        0x00,
        0x00,
        0x00,
        0x01,
        0x00,
        0x00,
        0x00,
        0x01,
        0x08,
        0x02,
        0x00,
        0x00,
        0x00,
        0x90,
        0x77,
        0x53,
        0xDE,
        0x00,
        0x00,
        0x00,
        0x0C,
        0x49,
        0x44,
        0x41,
        0x54,
        0x08,
        0xD7,
        0x63,
        0xD8,
        0xEB,
        0xFE,
        0x0F,
        0x00,
        0x03,
        0xA8,
        0x01,
        0xDE,
        0xB8,
        0xCA,
        0x3D,
        0xEE,
        0x00,
        0x00,
        0x00,
        0x00,
        0x49,
        0x45,
        0x4E,
        0x44,
        0xAE,
        0x42,
        0x60,
        0x82,
      ];
      await file.writeAsBytes(samplePng, flush: true);
    }
    return file.path;
  }
}
