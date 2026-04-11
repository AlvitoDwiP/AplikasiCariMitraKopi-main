import 'package:flutter/material.dart';
import 'package:server_coba/auth/kopi.services.dart';

class EditPage extends StatefulWidget {
  final String? kopiId;
  // ignore: non_constant_identifier_names
  final String? nama_kopi;
  final String? jumlah;

  const EditPage({
    super.key,
    this.kopiId,
    this.nama_kopi,
    this.jumlah,
    required String namaKopi,
    required String gambar,
  });

  @override
  State<EditPage> createState() => _EditPageState();
}

class _EditPageState extends State<EditPage> {
  late TextEditingController _controllerNamaKopi;
  late TextEditingController _controllerJumlah;
  Map<String, dynamic>? _kopiData;

  @override
  void initState() {
    super.initState();
    // Fetch the existing data for editing
    if (widget.kopiId != null) {
      _fetchDataById(widget.kopiId!);
    }
    _controllerNamaKopi = TextEditingController(text: widget.nama_kopi);
    _controllerJumlah = TextEditingController(text: widget.jumlah);
  }

  Future<void> _fetchDataById(String kopiId) async {
    try {
      final data = await KopiService.getDataById(kopiId);
      if (data.exists) {
        setState(() {
          _kopiData = data.data();
          _controllerNamaKopi.text = _kopiData?['nama_kopi'] ?? '';
          _controllerJumlah.text = _kopiData?['jumlah'] ?? '';
        });
      }
    } catch (error) {
      debugPrint('Error fetching data: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown,
        title: const Text("Edit Kopi Page"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Jenis Kopi",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _controllerNamaKopi,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Masukkan jenis kopi",
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "Jumlah",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _controllerJumlah,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Masukkan jumlah kopi",
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.brown),
              onPressed: () async {
                if (widget.kopiId != null) {
                  final messenger = ScaffoldMessenger.of(context);
                  await _updateData();
                  if (!mounted) {
                    return;
                  }
                  messenger.showSnackBar(
                    const SnackBar(
                      content: Text('Data berhasil diupdate'),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _updateData() async {
    final namaKopi = _controllerNamaKopi.text;
    final jumlah = _controllerJumlah.text;

    try {
      await KopiService.update(
        kopiId: widget.kopiId!,
        nama_kopi: namaKopi,
        jumlah: jumlah,
      );

      if (!mounted) {
        return;
      }

      Navigator.pop(context);
    } catch (error) {
      debugPrint('Error updating data: $error');
    }
  }
}
