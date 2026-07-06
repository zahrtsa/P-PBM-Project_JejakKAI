import 'dart:io'; // Wajib ditambahkan untuk memproses File foto
import 'package:jejakkai/global_libraries.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl({required this.remoteDataSource});

  @override
  Future<ProfileEntity> getCurrentUserProfile() async {
    try {
      final profileModel = await remoteDataSource.getCurrentUser();
      return profileModel;
    } catch (e) {
      throw Exception('Gagal mengambil data profil: $e');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await remoteDataSource.logout();
    } catch (e) {
      throw Exception('Gagal keluar akun: $e');
    }
  }

  @override
  Future<String> uploadProfilePicture(File imageFile, String userId) async {
    try {
      return await remoteDataSource.uploadProfilePicture(
        imageFile: imageFile,
        userId: userId,
      );
    } catch (e) {
      throw Exception('Gagal memperbarui foto profil: $e');
    }
  }
}
