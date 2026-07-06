import 'package:jejakkai/global_libraries.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardRemoteDataSource remoteDataSource;

  DashboardRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<BarangEntity>> getLatestBarangTemuan() async {
    try {
      final rawData = await remoteDataSource.getLatestBarangTemuan();

      return rawData.map((item) {
        final normalizedJson = {
          'id': item['id']?.toString() ?? '',
          'nomor_laporan': item['nomor_laporan'] ?? '',
          'nama_barang': item['nama_barang'] ?? item['title'] ?? '',
          'kategori_barang': item['kategori_barang'] ?? item['category'] ?? '',
          'lokasi_ditemukan':
              item['lokasi_ditemukan'] ?? item['location'] ?? '',
          'created_at': item['created_at'] ?? item['time'] ?? '',
          'deskripsi': item['deskripsi'] ?? item['description'] ?? '',
          'petugas_id': item['petugas_id'] ?? '',
          'foto_temuan_url': item['foto_temuan_url'] ?? item['imageUrl'] ?? '',
          'status': item['status'] ?? 'Tersedia',
          'rute_berangkat': item['rute_berangkat'] ?? '',
          'rute_tujuan': item['rute_tujuan'] ?? '',
          'status_penyimpanan': item['status_penyimpanan'] ?? 'amankan',

          // Jika ada data klaim, di-map juga di sini
          if (item['claims'] != null)
            'claims': (item['claims'] as List).map((c) {
              return {
                'id': c['id']?.toString() ?? '',
                'item_id': c['item_id']?.toString() ?? '',
                'user_id': c['user_id']?.toString() ?? '',
                'status_klaim': c['status_klaim'] ?? 'pending',
                'nomor_klaim': c['nomor_klaim'] ?? '',
                'nik_klaim': c['nik_klaim'] ?? '',
                'no_hp_klaim': c['no_hp_klaim'] ?? '',
                'bukti_foto_url': c['bukti_foto_url'],
                'created_at': c['created_at'] ?? '',
              };
            }).toList(),
        };

        return BarangModel.fromJson(normalizedJson).toEntity();
      }).toList();
    } catch (e) {
      throw Exception(
        "Gagal memuat barang terbaru di repository dashboard: $e",
      );
    }
  }
}
