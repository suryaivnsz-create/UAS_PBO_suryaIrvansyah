class Disaster {
  final int id;
  final String jenisBencana;
  final String lokasi;
  final String tanggal;
  final String deskripsi;
  final String status;

  Disaster({
    required this.id,
    required this.jenisBencana,
    required this.lokasi,
    required this.tanggal,
    required this.deskripsi,
    required this.status,
  });

  factory Disaster.fromJson(Map<String, dynamic> json) {
    return Disaster(
      id: json['id'],
      jenisBencana: json['jenis_bencana'],
      lokasi: json['lokasi'],
      tanggal: json['tanggal'],
      deskripsi: json['deskripsi'],
      status: json['status'],
    );
  }
}
