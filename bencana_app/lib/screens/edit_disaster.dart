import 'package:flutter/material.dart';
import '../models/disaster.dart';
import '../services/api_service.dart';

class EditDisaster extends StatelessWidget {
  final Disaster disaster;

  EditDisaster({required this.disaster});

  @override
  Widget build(BuildContext context) {
    final jenis = TextEditingController(text: disaster.jenisBencana);
    final lokasi = TextEditingController(text: disaster.lokasi);
    final tanggal = TextEditingController(text: disaster.tanggal);
    final deskripsi = TextEditingController(text: disaster.deskripsi);

    return Scaffold(
      appBar: AppBar(title: Text('Edit Bencana')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(controller: jenis),
            TextField(controller: lokasi),
            TextField(controller: tanggal),
            TextField(controller: deskripsi),
            ElevatedButton(
              onPressed: () async {
                await ApiService().updateDisaster(disaster.id, {
                  'jenis_bencana': jenis.text,
                  'lokasi': lokasi.text,
                  'tanggal': tanggal.text,
                  'deskripsi': deskripsi.text,
                  'status': disaster.status,
                });
                Navigator.pop(context);
              },
              child: Text('Update'),
            )
          ],
        ),
      ),
    );
  }
}
