import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

Future<UploadTask> uploadSelectedFile(
  Reference reference,
  XFile file,
) async {
  final bytes = await file.readAsBytes();
  return reference.putData(
    bytes,
    SettableMetadata(contentType: file.mimeType),
  );
}
