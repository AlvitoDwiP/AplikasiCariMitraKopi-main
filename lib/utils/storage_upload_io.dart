import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

Future<UploadTask> uploadSelectedFile(
  Reference reference,
  XFile file,
) async {
  return reference.putFile(File(file.path));
}
