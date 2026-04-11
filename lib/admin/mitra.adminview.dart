import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:server_coba/mitra/edit.mitra.dart';
import 'package:server_coba/shared/helpers/app_feedback.dart';
import 'package:server_coba/shared/widgets/mitra_card.dart';

import '../auth/mitra.service.dart';
import 'add.mitra.admin.dart';

class ViewMitraAdmin extends StatefulWidget {
  const ViewMitraAdmin({super.key});

  @override
  State<ViewMitraAdmin> createState() => _ViewMitraState();
}

class _ViewMitraState extends State<ViewMitraAdmin> {
  List<QueryDocumentSnapshot<Map<String, dynamic>>> mitraList = [];

  @override
  void initState() {
    super.initState();
    fetchMitraData();
  }

  Future<void> fetchMitraData() async {
    final mitraData = await MitraService.getAll();
    setState(() {
      mitraList = mitraData.docs;
    });
  }

  Future<void> deleteMitra(String mitraId) async {
    await MitraService.delete(mitraId: mitraId);
    fetchMitraData();
  }

  Future<void> _openMitraDetail(
    BuildContext context,
    QueryDocumentSnapshot<Map<String, dynamic>> document,
  ) async {
    final mitraData = document.data();
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditMitra(
          mitraId: document.id,
          namaToko: mitraData['nama_toko'].toString(),
          gambar: mitraData['gambar'].toString(),
          description: mitraData['description'].toString(),
          noHp: mitraData['no_hp'].toString(),
          alamat: mitraData['alamat'].toString(),
          product: mitraData['product'].toString(),
          jamBuka: mitraData['jam_buka'].toString(),
          location: mitraData['location'] as GeoPoint,
          latitude: '',
          longitude: '',
        ),
      ),
    );
  }

  Future<void> _confirmDelete(String mitraId) async {
    final shouldDelete = await AppFeedback.showConfirmationDialog(
      context,
      title: 'Hapus Mitra',
      message: 'Apakah Anda yakin ingin menghapus mitra ini?',
      confirmLabel: 'Hapus',
    );

    if (shouldDelete == true) {
      await deleteMitra(mitraId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown,
        automaticallyImplyLeading: false,
        title: const Row(
          children: [
            Icon(Icons.store),
            SizedBox(width: 8.0),
            Text('Daftar Mitra'),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            backgroundColor: Colors.brown,
            child: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddMitraAdmin()),
              ).then((_) {
                setState(() {});
              });
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: mitraList.length,
          itemBuilder: (context, index) {
            final mitraData = mitraList[index].data();
            final mitraId = mitraList[index].id;

            return MitraCard(
              imageUrl: mitraData['gambar'].toString(),
              name: mitraData['nama_toko'].toString(),
              address: mitraData['alamat'].toString(),
              openHours: mitraData['jam_buka'].toString(),
              product: mitraData['product'].toString(),
              onTap: () => _openMitraDetail(context, mitraList[index]),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => _confirmDelete(mitraId),
              ),
            );
          },
        ),
      ),
    );
  }
}
