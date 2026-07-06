import 'dart:io';

import 'package:jejakkai/global_libraries.dart';

abstract class BarangRemoteDataSource {
  Future<List<BarangModel>> getAllBarangTemuan();
  Future<void> tambahBarangTemuan(Map<String, dynamic> barangData);
  Future<void> updateBarangTemuan(String id, Map<String, dynamic> barangData);
  Future<void> hapusBarangTemuan(String id);
}

class BarangRemoteDataSourceImpl implements BarangRemoteDataSource {
  final SupabaseClient supabaseClient;

  BarangRemoteDataSourceImpl(this.supabaseClient);

  @override
  Future<List<BarangModel>> getAllBarangTemuan() async {
    final response = await supabaseClient
        .from('found_items')
        .select()
        .order('created_at', ascending: false);

    return (response as List).map((e) => BarangModel.fromJson(e)).toList();
  }

  @override
  Future<void> tambahBarangTemuan(Map<String, dynamic> barangData) async {
    try {
      String? publicUrl;

      if (barangData.containsKey('local_image_path') &&
          barangData['local_image_path'] != null &&
          barangData['local_image_path'].toString().isNotEmpty) {
        final String localPath = barangData['local_image_path'];
        final File fileGambar = File(localPath);
        final String namaFile =
            'temuan_${DateTime.now().millisecondsSinceEpoch}.png';

        await supabaseClient.storage
            .from('found_goods')
            .upload(namaFile, fileGambar);

        publicUrl = supabaseClient.storage
            .from('found_goods')
            .getPublicUrl(namaFile);
      }

      final Map<String, dynamic> queryData = {
        'nomor_laporan': barangData['nomor_laporan'],
        'nama_barang': barangData['nama_barang'],
        'kategori_barang': barangData['kategori_barang'],
        'lokasi_ditemukan': barangData['lokasi_ditemukan'],
        'lokasi_penyimpanan': barangData['lokasi_penyimpanan'] ?? '',
        'rute_berangkat': barangData['rute_berangkat'] ?? '',
        'rute_tujuan': barangData['rute_tujuan'] ?? '',
        'deskripsi': barangData['deskripsi'] ?? '',
        'status': barangData['status'] ?? 'Tersedia',
        'waktu_ditemukan': DateTime.now().toIso8601String(),
        'petugas_id': barangData['petugas_id'],
      };

      if (publicUrl != null) {
        queryData['foto_temuan_url'] = publicUrl;
      }

      await supabaseClient.from('found_items').insert(queryData);
    } catch (e) {
      throw Exception('Gagal menyimpan barang temuan ke database Supabase: $e');
    }
  }

  @override
  Future<void> updateBarangTemuan(
    String id,
    Map<String, dynamic> barangData,
  ) async {
    try {
      String? publicUrl;

      if (barangData.containsKey('local_image_path') &&
          barangData['local_image_path'] != null &&
          barangData['local_image_path'].toString().isNotEmpty) {
        final String localPath = barangData['local_image_path'];
        final File fileGambar = File(localPath);
        final String namaFile =
            'temuan_${DateTime.now().millisecondsSinceEpoch}.png';

        await supabaseClient.storage
            .from('found_goods')
            .upload(namaFile, fileGambar);

        publicUrl = supabaseClient.storage
            .from('found_goods')
            .getPublicUrl(namaFile);
      }

      final Map<String, dynamic> queryData = Map.from(barangData)
        ..remove('local_image_path');
      if (publicUrl != null) {
        queryData['foto_temuan_url'] = publicUrl;
      }

      await supabaseClient.from('found_items').update(queryData).eq('id', id);
    } catch (e) {
      throw Exception('Gagal memperbarui data barang temuan di database: $e');
    }
  }

  @override
  Future<void> hapusBarangTemuan(String id) async {
    await supabaseClient.from('found_items').delete().eq('id', id);
  }
}
