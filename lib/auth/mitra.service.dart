import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

import 'package:server_coba/utils/storage_upload.dart';

class MitraCollection {
  MitraCollection._();
  static final CollectionReference<Map<String, dynamic>> mitra =
      FirebaseFirestore.instance.collection('mitra');
}

class MitraService {
  static Future<QuerySnapshot<Map<String, dynamic>>> getAll() async {
    return MitraCollection.mitra.get();
  }

  static Future<void> delete({required String mitraId}) async {
    return MitraCollection.mitra.doc(mitraId).delete();
  }

  static Future<void> insert({
    required String nama_toko,
    required String description,
    required String no_hp,
    required String alamat,
    required XFile gambarFile,
    required String product,
    required String jam_buka,
    required GeoPoint location,
  }) async {
    String gambarURL = await _uploadImage(gambarFile);
    await MitraCollection.mitra.add({
      'nama_toko': nama_toko,
      'description': description,
      'no_hp': no_hp,
      'alamat': alamat,
      'gambar': gambarURL,
      'product': product,
      'jam_buka': jam_buka,
      'location': location,
    });
  }

  static Future<String> _uploadImage(XFile imageFile) async {
    Reference ref = FirebaseStorage.instance
        .ref()
        .child('gambar')
        .child(DateTime.now().toString());
    UploadTask uploadTask = await uploadSelectedFile(ref, imageFile);
    TaskSnapshot snapshot = await uploadTask;
    String downloadURL = await snapshot.ref.getDownloadURL();
    return downloadURL;
  }
}
