import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

Future<UploadTask> uploadSelectedFile(
  Reference reference,
  XFile file,
) {
  throw UnsupportedError('Uploading files is not supported on this platform.');
}
