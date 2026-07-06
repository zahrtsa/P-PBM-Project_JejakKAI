import 'dart:io'; //  Wajib ditambahkan untuk memproses File foto
import 'package:jejakkai/global_libraries.dart';

abstract class ProfileRemoteDataSource {
  Future<ProfileModel> getCurrentUser();
  Future<void> logout();
  Future<String> uploadProfilePicture({
    required File imageFile,
    required String userId,
  });
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final SupabaseClient supabaseClient;

  ProfileRemoteDataSourceImpl(this.supabaseClient);

  @override
  Future<ProfileModel> getCurrentUser() async {
    final user = supabaseClient.auth.currentUser;
    if (user == null) throw Exception('User tidak ditemukan atau belum login');

    final response = await supabaseClient
        .from('profiles')
        .select()
        .eq('id', user.id)
        .single();

    return ProfileModel.fromJson(response);
  }

  @override
  Future<void> logout() async {
    await supabaseClient.auth.signOut();
  }

  @override
  Future<String> uploadProfilePicture({
    required File imageFile,
    required String userId,
  }) async {
    try {
      final String fileName =
          '${userId}_${DateTime.now().millisecondsSinceEpoch}.jpg';

      await supabaseClient.storage
          .from('foto_profil')
          .upload(
            fileName,
            imageFile,
            fileOptions: const FileOptions(cacheControl: '3600', upsert: true),
          );

      final String publicUrl = supabaseClient.storage
          .from('foto_profil')
          .getPublicUrl(fileName);

      await supabaseClient
          .from('profiles')
          .update({'foto_url': publicUrl})
          .eq('id', userId);

      return publicUrl;
    } catch (e) {
      throw Exception('Gagal memproses unggahan foto profil: $e');
    }
  }
}
