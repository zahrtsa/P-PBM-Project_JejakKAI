import 'package:jejakkai/global_libraries.dart';

class LaporanModel extends LaporanEntity {
  const LaporanModel({
    required super.id,
    required super.userId,
    required super.nomorLaporan,
    required super.title,
    required super.category,
    required super.locationType,
    super.station,
    super.routeFrom,
    super.routeTo,
    required super.specificArea,
    required super.incidentTime,
    required super.description,
    required super.status,
    super.imageUrl,
    required super.createdAt,
    required super.reporterName,
    required super.whatsapp,
  });

  factory LaporanModel.fromJson(Map<String, dynamic> json) {
    final String jenisLokasi = json['jenis_lokasi'] ?? 'stasiun';
    Map<String, dynamic> detail = {};

    if (jenisLokasi == 'kereta' && json['train_lost_details'] != null) {
      detail = json['train_lost_details'] is List
          ? (json['train_lost_details'] as List).first
          : json['train_lost_details'];
    } else if (jenisLokasi == 'stasiun' &&
        json['station_lost_details'] != null) {
      detail = json['station_lost_details'] is List
          ? (json['station_lost_details'] as List).first
          : json['station_lost_details'];
    }

    return LaporanModel(
      id: json['id']?.toString() ?? '',
      userId: json['user_id']?.toString() ?? '',
      nomorLaporan: json['nomor_laporan'] ?? '',
      title: json['nama_barang'] ?? '',
      category: json['kategori_barang'] ?? '',
      locationType: jenisLokasi,
      description: json['deskripsi'] ?? '',
      status: json['status'] ?? 'Pending',
      imageUrl: json['foto_barang_url'],
      createdAt: DateTime.parse(
        json['created_at'] ?? DateTime.now().toIso8601String(),
      ),
      station: detail['stasiun'],
      routeFrom: detail['rute_berangkat'],
      routeTo: detail['rute_tujuan'],
      specificArea: detail['lokasi_spesifik'] ?? '',
      incidentTime: DateTime.parse(
        detail['perkiraan_waktu'] ?? DateTime.now().toIso8601String(),
      ),
      reporterName: json['profiles']?['nama_lengkap'] ?? 'Pengguna',
      whatsapp: json['profiles']?['no_hp'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return toJsonUtama();
  }

  Map<String, dynamic> toJsonUtama() {
    return {
      'user_id': userId,
      'nomor_laporan': nomorLaporan,
      'nama_barang': title,
      'kategori_barang': category,
      'foto_barang_url': imageUrl,
      'deskripsi': description,
      'jenis_lokasi': locationType,
      'status': status,
    };
  }

  Map<String, dynamic> toJsonDetail(String reportId) {
    if (locationType == 'kereta') {
      return {
        'report_id': reportId,
        'rute_berangkat': routeFrom ?? '',
        'rute_tujuan': routeTo ?? '',
        'lokasi_spesifik': specificArea,
        'perkiraan_waktu': incidentTime.toIso8601String(),
      };
    } else {
      return {
        'report_id': reportId,
        'stasiun': station ?? '',
        'lokasi_spesifik': specificArea,
        'perkiraan_waktu': incidentTime.toIso8601String(),
      };
    }
  }
}
