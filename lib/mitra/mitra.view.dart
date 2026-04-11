import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:server_coba/location/user.location.dart';
import 'package:server_coba/mitra/edit.mitra.dart';
import 'package:server_coba/shared/widgets/mitra_card.dart';

import '../auth/mitra.service.dart';

class ViewMitra extends StatefulWidget {
  const ViewMitra({super.key});

  @override
  State<ViewMitra> createState() => _ViewMitraState();
}

class _ViewMitraState extends State<ViewMitra> {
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
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.brown,
        child: const Icon(Icons.map_outlined),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MyLocation()),
          );
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView.builder(
          itemCount: mitraList.length,
          itemBuilder: (context, index) {
            final mitraData = mitraList[index].data();

            return MitraCard(
              imageUrl: mitraData['gambar'].toString(),
              name: mitraData['nama_toko'].toString(),
              address: mitraData['alamat'].toString(),
              openHours: mitraData['jam_buka'].toString(),
              product: mitraData['product'].toString(),
              onTap: () => _openMitraDetail(context, mitraList[index]),
            );
          },
        ),
      ),
    );
  }
}
