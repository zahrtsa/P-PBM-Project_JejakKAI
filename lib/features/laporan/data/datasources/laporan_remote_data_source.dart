import 'dart:io';

import 'package:jejakkai/global_libraries.dart';

abstract class LaporanRemoteDataSource {
  Future<List<LaporanModel>> getRiwayatLaporan();
  Future<void> createLaporan(LaporanModel laporan);
  Future<void> deleteLaporan(String id);
  Future<void> updateLaporan(LaporanModel laporan);
  Future<void> updateStatusLaporan(String id, String statusBaru);
  Future<String> uploadLaporanImage(File imageFile);
}

class LaporanRemoteDataSourceImpl implements LaporanRemoteDataSource {
  final SupabaseClient supabaseClient;

  LaporanRemoteDataSourceImpl(this.supabaseClient);

  @override
  Future<String> uploadLaporanImage(File imageFile) async {
    try {
      final String fileExtension = imageFile.path.split('.').last;
      final String fileName =
          'img_${DateTime.now().millisecondsSinceEpoch}.$fileExtension';

      await supabaseClient.storage
          .from('lost_goods')
          .upload(
            fileName,
            imageFile,
            fileOptions: const FileOptions(upsert: true),
          );

      final String publicUrl = supabaseClient.storage
          .from('lost_goods')
          .getPublicUrl(fileName);
      return publicUrl;
    } catch (e) {
      throw Exception('Gagal mengunggah foto barang: $e');
    }
  }

  @override
  Future<List<LaporanModel>> getRiwayatLaporan() async {
    final response = await supabaseClient
        .from('lost_reports')
        .select('*, train_lost_details(*), station_lost_details(*)')
        .order('created_at', ascending: false);

    return (response as List)
        .map((json) => LaporanModel.fromJson(json))
        .toList();
  }

  @override
  Future<void> createLaporan(LaporanModel laporan) async {
    final reportResponse = await supabaseClient
        .from('lost_reports')
        .insert(laporan.toJsonUtama())
        .select('id')
        .single();

    final String generatedReportId = reportResponse['id'];

    if (laporan.locationType.toLowerCase() == 'kereta') {
      await supabaseClient
          .from('train_lost_details')
          .insert(laporan.toJsonDetail(generatedReportId));
    } else {
      await supabaseClient
          .from('station_lost_details')
          .insert(laporan.toJsonDetail(generatedReportId));
    }
  }

  @override
  Future<void> deleteLaporan(String id) async {
    try {
      final dataLaporan = await supabaseClient
          .from('lost_reports')
          .select('foto_barang_url')
          .eq('id', id)
          .maybeSingle();

      if (dataLaporan != null && dataLaporan['foto_barang_url'] != null) {
        final String imageUrl = dataLaporan['foto_barang_url'];

        final Uri uri = Uri.parse(imageUrl);
        final String fileName = uri.pathSegments.last;

        if (fileName.isNotEmpty) {
          await supabaseClient.storage.from('lost_goods').remove([fileName]);
          print("REMOTE DEBUG: Gambar $fileName berhasil dihapus dari bucket.");
        }
      }
    } catch (storageError) {
      print(
        "REMOTE DEBUG WARNING: Gagal menghapus gambar dari bucket storage: $storageError",
      );
    }

    await supabaseClient.from('lost_reports').delete().eq('id', id);
  }

  @override
  Future<void> updateLaporan(LaporanModel laporan) async {
    await supabaseClient
        .from('lost_reports')
        .update(laporan.toJsonUtama())
        .eq('id', laporan.id);

    await supabaseClient
        .from('train_lost_details')
        .delete()
        .eq('report_id', laporan.id);

    await supabaseClient
        .from('station_lost_details')
        .delete()
        .eq('report_id', laporan.id);

    if (laporan.locationType.toLowerCase() == 'kereta') {
      await supabaseClient
          .from('train_lost_details')
          .insert(laporan.toJsonDetail(laporan.id));
    } else {
      await supabaseClient
          .from('station_lost_details')
          .insert(laporan.toJsonDetail(laporan.id));
    }
  }

  @override
  Future<void> updateStatusLaporan(String id, String statusBaru) async {
    await supabaseClient
        .from('lost_reports')
        .update({'status': statusBaru})
        .eq('id', id);
  }
}
