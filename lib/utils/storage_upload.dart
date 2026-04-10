import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

import 'storage_upload_stub.dart'
    if (dart.library.io) 'storage_upload_io.dart'
    if (dart.library.html) 'storage_upload_web.dart' as upload_impl;

Future<UploadTask> uploadSelectedFile(
  Reference reference,
  XFile file,
) {
  return upload_impl.uploadSelectedFile(reference, file);
}
