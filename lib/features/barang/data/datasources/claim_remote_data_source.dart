import 'dart:io';

import 'package:jejakkai/global_libraries.dart';

abstract class ClaimRemoteDataSource {
  Future<List<Map<String, dynamic>>> getRiwayatKlaim();
  Future<List<ClaimModel>> getAllKlaimMasuk();
  Future<void> updateStatusKlaim(String claimId, String status);
  Future<void> submitClaim({
    required String itemId,
    required String nikKlaim,
    required String noHpKlaim,
    required File fotoBukti,
  });
}

class ClaimRemoteDataSourceImpl implements ClaimRemoteDataSource {
  final SupabaseClient supabaseClient;

  ClaimRemoteDataSourceImpl(this.supabaseClient);

  @override
  Future<List<Map<String, dynamic>>> getRiwayatKlaim() async {
    final user = supabaseClient.auth.currentUser;
    if (user == null) return [];

    final response = await supabaseClient
        .from('claims')
        .select('*, found_items(*)')
        .eq('user_id', user.id)
        .order('created_at', ascending: false);

    return response as List<Map<String, dynamic>>;
  }

  @override
  Future<List<ClaimModel>> getAllKlaimMasuk() async {
    // Penggunaan '*' memastikan kolom 'nomor_klaim' dan 'no_hp_klaim' ikut ditarik
    final response = await supabaseClient
        .from('claims')
        .select('*, found_items(*)')
        .order('created_at', ascending: false);

    return (response as List).map((e) => ClaimModel.fromJson(e)).toList();
  }

  @override
  Future<void> updateStatusKlaim(String claimId, String status) async {
    try {
      await supabaseClient
          .from('claims')
          .update({'status_klaim': status})
          .eq('id', claimId);
    } catch (e) {
      throw Exception('Gagal memperbarui status klaim di database: $e');
    }
  }

  @override
  Future<void> submitClaim({
    required String itemId,
    required String nikKlaim,
    required String noHpKlaim,
    required File fotoBukti,
  }) async {
    try {
      final user = supabaseClient.auth.currentUser;
      if (user == null) throw Exception('User tidak terautentikasi');

      final String fileExtension = fotoBukti.path.split('.').last;
      final String fileName =
          'claim_${DateTime.now().millisecondsSinceEpoch}.$fileExtension';
      final String pathName = 'claims_proof/$fileName';

      await supabaseClient.storage
          .from('found_goods')
          .upload(
            pathName,
            fotoBukti,
            fileOptions: const FileOptions(cacheControl: '3600', upsert: false),
          );

      final String publicUrl = supabaseClient.storage
          .from('found_goods')
          .getPublicUrl(pathName);

      final String nomorKlaim = 'CLM-${DateTime.now().millisecondsSinceEpoch}';

      await supabaseClient.from('claims').insert({
        'item_id': itemId,
        'user_id': user.id,
        'nomor_klaim': nomorKlaim,
        'nik_klaim': nikKlaim,
        'no_hp_klaim': noHpKlaim,
        'bukti_foto_url': publicUrl,
        'status_klaim': 'Menunggu Konfirmasi',
      });
    } catch (e) {
      throw Exception('Gagal memproses pengajuan klaim: $e');
    }
  }
}
