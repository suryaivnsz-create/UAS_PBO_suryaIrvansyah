import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AddDisaster extends StatelessWidget {
  final jenis = TextEditingController();
  final lokasi = TextEditingController();
  final tanggal = TextEditingController();
  final deskripsi = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tambah Bencana')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(controller: jenis, decoration: InputDecoration(labelText: 'Jenis')),
            TextField(controller: lokasi, decoration: InputDecoration(labelText: 'Lokasi')),
            TextField(controller: tanggal, decoration: InputDecoration(labelText: 'Tanggal (YYYY-MM-DD)')),
            TextField(controller: deskripsi, decoration: InputDecoration(labelText: 'Deskripsi')),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await ApiService().addDisaster({
                  'jenis_bencana': jenis.text,
                  'lokasi': lokasi.text,
                  'tanggal': tanggal.text,
                  'deskripsi': deskripsi.text,
                  'status': 'aktif',
                });
                Navigator.pop(context);
              },
              child: Text('Simpan'),
            )
          ],
        ),
      ),
    );
  }
}
