import '../../domain/entities/barang_entity.dart';

class BarangModel extends BarangEntity {
  final String ruteBerangkat;
  final String ruteTujuan;
  final String? petugasId;

  const BarangModel({
    required super.id,
    required super.nomorLaporan,
    required super.title,
    required super.category,
    required super.location,
    required super.time,
    required super.imageUrl,
    required super.status, // 🟢 Oper ke super entity
    required this.ruteBerangkat,
    required this.ruteTujuan,
    this.petugasId,
    super.rute,
    super.description,
    super.storage,
  });

  BarangEntity toEntity() {
    return BarangEntity(
      id: id,
      nomorLaporan: nomorLaporan,
      title: title,
      category: category,
      location: location,
      time: time,
      imageUrl: imageUrl,
      status: status, // 🟢 Map aman ke Entity
      rute: rute,
      description: description,
      storage: storage,
    );
  }

  factory BarangModel.fromJson(Map<String, dynamic> json) {
    String? ruteGabungan;
    final String departures = json['rute_berangkat'] ?? '';
    final String arrivals = json['rute_tujuan'] ?? '';

    if (departures.isNotEmpty && arrivals.isNotEmpty) {
      ruteGabungan = '$departures – $arrivals';
    } else if (departures.isNotEmpty) {
      ruteGabungan = departures;
    } else if (arrivals.isNotEmpty) {
      ruteGabungan = arrivals;
    }

    return BarangModel(
      id: json['id']?.toString() ?? '',
      nomorLaporan: json['nomor_laporan'] ?? '',
      ruteBerangkat: departures,
      ruteTujuan: arrivals,
      petugasId: json['petugas_id']?.toString(),
      title: json['nama_barang'] ?? '',
      category: json['kategori_barang'] ?? 'Lainnya',
      location: json['lokasi_ditemukan'] ?? '',
      time: json['waktu_ditemukan'] ?? json['created_at'] ?? '',
      imageUrl: json['foto_temuan_url'] ?? '',
      status: json['status'] ?? 'amankan',
      rute: ruteGabungan,
      description: json['deskripsi'],
      storage: json['lokasi_penyimpanan'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id.isNotEmpty) 'id': id,
      'nomor_laporan': nomorLaporan,
      'nama_barang': title,
      'kategori_barang': category,
      'lokasi_ditemukan': location,
      'rute_berangkat': ruteBerangkat,
      'rute_tujuan': ruteTujuan,
      'foto_temuan_url': imageUrl,
      'deskripsi': description,
      'lokasi_penyimpanan': storage,
      'status': status,
      'petugas_id': petugasId,
    };
  }
}
