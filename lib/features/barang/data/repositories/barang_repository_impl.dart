import 'package:jejakkai/global_libraries.dart';

class BarangRepositoryImpl implements BarangRepository {
  final BarangRemoteDataSource remoteDataSource;

  BarangRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<BarangEntity>> getAllBarangTemuan() async {
    try {
      final listModel = await remoteDataSource.getAllBarangTemuan();
      return listModel.map((model) => model.toEntity()).toList();
    } catch (e) {
      throw Exception('Gagal memuat barang di repository layer: $e');
    }
  }

  @override
  Future<void> tambahBarangTemuan(Map<String, dynamic> barangData) async {
    try {
      final Map<String, dynamic> finalData = Map<String, dynamic>.from(
        barangData,
      );

      if (finalData['nomor_laporan'] == null ||
          finalData['nomor_laporan'].toString().trim().isEmpty) {
        finalData['nomor_laporan'] = IdGeneratorHelper.generateBarangTemuanId();
      }

      if (finalData['lokasi_penyimpanan'] == null ||
          finalData['lokasi_penyimpanan'].toString().trim().isEmpty) {
        finalData['lokasi_penyimpanan'] = '-';
      }

      if (finalData['status'] == null ||
          finalData['status'].toString().trim().isEmpty) {
        finalData['status'] = 'Tersedia';
      }

      if (finalData.containsKey('status_penyimpanan')) {
        finalData.remove('status_penyimpanan');
      }

      await remoteDataSource.tambahBarangTemuan(finalData);
    } catch (e) {
      throw Exception('Gagal menyimpan barang temuan di repository layer: $e');
    }
  }

  @override
  Future<void> updateBarangTemuan(
    String id,
    Map<String, dynamic> barangData,
  ) async {
    try {
      final Map<String, dynamic> finalUpdateData = {};

      // Cek dan map satu per satu dari key UI/BLoC ke nama kolom asli DB Supabase
      if (barangData.containsKey('nama_barang'))
        finalUpdateData['nama_barang'] = barangData['nama_barang'];
      if (barangData.containsKey('title'))
        finalUpdateData['nama_barang'] = barangData['title'];

      // Kasus Utama: Ubah 'category' menjadi 'kategori_barang' agar tidak memicu error PGRST204
      if (barangData.containsKey('kategori_barang'))
        finalUpdateData['kategori_barang'] = barangData['kategori_barang'];
      if (barangData.containsKey('category'))
        finalUpdateData['kategori_barang'] = barangData['category'];

      if (barangData.containsKey('lokasi_ditemukan'))
        finalUpdateData['lokasi_ditemukan'] = barangData['lokasi_ditemukan'];
      if (barangData.containsKey('location'))
        finalUpdateData['lokasi_ditemukan'] = barangData['location'];

      if (barangData.containsKey('lokasi_penyimpanan'))
        finalUpdateData['lokasi_penyimpanan'] =
            barangData['lokasi_penyimpanan'];
      if (barangData.containsKey('storage'))
        finalUpdateData['lokasi_penyimpanan'] = barangData['storage'];

      if (barangData.containsKey('deskripsi'))
        finalUpdateData['deskripsi'] = barangData['deskripsi'];
      if (barangData.containsKey('description'))
        finalUpdateData['deskripsi'] = barangData['description'];

      if (barangData.containsKey('waktu_ditemukan'))
        finalUpdateData['waktu_ditemukan'] = barangData['waktu_ditemukan'];
      if (barangData.containsKey('time'))
        finalUpdateData['waktu_ditemukan'] = barangData['time'];

      if (finalUpdateData.isEmpty) {
        return;
      }

      // Kirim data yang sudah di-mapping aman ke Remote Data Source
      await remoteDataSource.updateBarangTemuan(id, finalUpdateData);
    } catch (e) {
      throw Exception('Gagal mengubah data barang di repository layer: $e');
    }
  }

  @override
  Future<void> hapusBarangTemuan(String id) async {
    try {
      await remoteDataSource.hapusBarangTemuan(id);
    } catch (e) {
      throw Exception('Gagal menghapus data barang di repository layer: $e');
    }
  }
}
