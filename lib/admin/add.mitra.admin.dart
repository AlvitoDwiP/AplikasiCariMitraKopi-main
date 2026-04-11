import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'package:server_coba/shared/helpers/app_feedback.dart';
import 'package:server_coba/shared/widgets/mitra_form_fields.dart';

import '../auth/mitra.service.dart';

class AddMitraAdmin extends StatefulWidget {
  const AddMitraAdmin({super.key});

  @override
  State<AddMitraAdmin> createState() => _AddMitraState();
}

class _AddMitraState extends State<AddMitraAdmin> {
  final ImagePicker _imagePicker = ImagePicker();
  XFile? _image;
  Uint8List? _imageBytes;
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _alamatController = TextEditingController();
  final TextEditingController _jamBukaController = TextEditingController();
  final TextEditingController _produkController = TextEditingController();
  final TextEditingController _deskripsiController = TextEditingController();
  final TextEditingController _lokasiController = TextEditingController();
  final TextEditingController _noHpController = TextEditingController();

  Future<void> _pickImage(ImageSource source) async {
    final pickedImage = await _imagePicker.pickImage(source: source);
    if (pickedImage != null) {
      final pickedBytes = await pickedImage.readAsBytes();
      setState(() {
        _image = pickedImage;
        _imageBytes = pickedBytes;
      });
    }
  }

  Future<void> _pickImageFromGallery() async {
    final pickedImage = await _imagePicker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedImage != null) {
      final pickedBytes = await pickedImage.readAsBytes();
      setState(() {
        _image = pickedImage;
        _imageBytes = pickedBytes;
      });
    }
  }

  GeoPoint _parseLocation(String rawLocation) {
    final lokasiSplit = rawLocation.split(',');
    final latitude = double.parse(lokasiSplit[0].trim());
    final longitude = double.parse(lokasiSplit[1].trim());
    return GeoPoint(latitude, longitude);
  }

  Future<void> _saveMitra() async {
    if (_image == null) {
      await AppFeedback.showErrorDialog(
        context,
        title: 'Error',
        message: 'Pilih gambar terlebih dahulu',
      );
      return;
    }

    try {
      await MitraService.insert(
        nama_toko: _namaController.text,
        description: _deskripsiController.text,
        no_hp: _noHpController.text,
        alamat: _alamatController.text,
        gambarFile: _image!,
        product: _produkController.text,
        jam_buka: _jamBukaController.text,
        location: _parseLocation(_lokasiController.text),
      );

      if (!mounted) {
        return;
      }

      AppFeedback.showSnackBar(
        context,
        message: 'Data berhasil ditambahkan',
        backgroundColor: Colors.green,
      );
      Navigator.pop(context);
    } catch (error) {
      if (!mounted) {
        return;
      }

      await AppFeedback.showErrorDialog(
        context,
        title: 'Error',
        message: 'Latitude dan Longitude harus berupa angka',
      );
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _alamatController.dispose();
    _jamBukaController.dispose();
    _produkController.dispose();
    _deskripsiController.dispose();
    _lokasiController.dispose();
    _noHpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown,
        title: const Text('Add Mitra'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MitraFormFields(
                nameController: _namaController,
                addressController: _alamatController,
                openHoursController: _jamBukaController,
                productController: _produkController,
                descriptionController: _deskripsiController,
                locationController: _lokasiController,
                phoneController: _noHpController,
                showIcons: true,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _pickImage(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Ambil Foto'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _pickImageFromGallery(),
                    icon: const Icon(Icons.photo_library),
                    label: const Text('Ambil dari Galeri'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown,
                    ),
                  ),
                ],
              ),
              if (_image != null) ...[
                const SizedBox(height: 16.0),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.memory(
                    _imageBytes!,
                    width: MediaQuery.of(context).size.width,
                    height: 200.0,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
              const SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: _saveMitra,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.brown),
                child: const Text('Simpan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
