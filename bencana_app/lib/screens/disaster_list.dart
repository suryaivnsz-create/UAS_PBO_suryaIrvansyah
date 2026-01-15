import 'package:flutter/material.dart';
import '../models/disaster.dart';
import '../services/api_service.dart';
import 'add_disaster.dart';
import 'edit_disaster.dart';

class DisasterList extends StatefulWidget {
  @override
  State<DisasterList> createState() => _DisasterListState();
}

class _DisasterListState extends State<DisasterList> {
  final ApiService api = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Laporan Bencana')),
      body: FutureBuilder<List<Disaster>>(
        future: api.getDisasters(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('Data kosong'));
          }

          final data = snapshot.data!;
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, i) {
              return Card(
                child: ListTile(
                  title: Text(data[i].jenisBencana),
                  subtitle: Text(data[i].lokasi),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EditDisaster(disaster: data[i]),
                      ),
                    ).then((_) => setState(() {}));
                  },
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      await api.deleteDisaster(data[i].id);
                      setState(() {});
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddDisaster()),
          ).then((_) => setState(() {}));
        },
      ),
    );
  }
}
