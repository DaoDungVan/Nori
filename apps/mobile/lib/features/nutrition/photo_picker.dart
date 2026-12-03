import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

/// Takes or picks a picture, shrunk on the device before it goes anywhere.
class PhotoPicker {
  const PhotoPicker();

  /// A browser on a computer only offers files.
  bool get hasCamera =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  /// Null when the person backs out.
  Future<Uint8List?> pick({required bool camera, double maxSide = 1024}) async {
    final file = await ImagePicker().pickImage(
      source: camera ? ImageSource.camera : ImageSource.gallery,
      maxWidth: maxSide,
      maxHeight: maxSide,
      imageQuality: 70,
      // Where the picture was taken is not needed.
      requestFullMetadata: false,
    );
    return file?.readAsBytes();
  }
}
