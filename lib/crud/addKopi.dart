import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'package:server_coba/shared/helpers/app_feedback.dart';

import '../auth/kopi.services.dart';

class AddPage extends StatefulWidget {
  const AddPage({super.key});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final TextEditingController _controllerNamaKopi = TextEditingController();
  final TextEditingController _controllerJumlah = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  XFile? _pickedImage;
  Uint8List? _pickedImageBytes;

  @override
  void dispose() {
    _controllerNamaKopi.dispose();
    _controllerJumlah.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    final pickedImage = await _picker.pickImage(source: source);

    if (pickedImage == null) {
      return;
    }

    final pickedBytes = await pickedImage.readAsBytes();
    setState(() {
      _pickedImage = pickedImage;
      _pickedImageBytes = pickedBytes;
    });
  }

  Future<void> _uploadData() async {
    if (_pickedImage == null) {
      AppFeedback.showSnackBar(
        context,
        message: 'Anda belum memilih gambar',
        backgroundColor: Colors.red,
      );
      return;
    }

    final namaKopi = _controllerNamaKopi.text;
    final jumlah = _controllerJumlah.text;

    if (namaKopi.isEmpty || jumlah.isEmpty) {
      await AppFeedback.showErrorDialog(
        context,
        title: 'Data masih kosong',
        message: 'Harap lengkapi semua kolom data',
      );
      return;
    }

    try {
      await KopiService.insert(
        nama_kopi: namaKopi,
        jumlah: jumlah,
        gambarFile: _pickedImage!,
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

      AppFeedback.showSnackBar(
        context,
        message: 'Terjadi kesalahan: $error',
        backgroundColor: Colors.red,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Kopi Page"),
        backgroundColor: Colors.brown,
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                "Jenis Kopi",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _controllerNamaKopi,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Masukkan Jenis Kopi',
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "Jumlah",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _controllerJumlah,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Masukkan Jumlah',
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () => _pickImage(ImageSource.gallery),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                ),
                icon: const Icon(Icons.photo_library),
                label: const Text(
                  'Pilih Gambar dari Galeri',
                  style: TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 8),
              ElevatedButton.icon(
                onPressed: () => _pickImage(ImageSource.camera),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                ),
                icon: const Icon(Icons.camera_alt),
                label: const Text(
                  'Ambil Gambar dari Kamera',
                  style: TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 16),
              if (_pickedImageBytes != null) Image.memory(_pickedImageBytes!),
              ElevatedButton(
                onPressed: _uploadData,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                ),
                child: const Text(
                  'Tambah Data',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
