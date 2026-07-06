import 'dart:io';
import 'package:jejakkai/global_libraries.dart';

abstract class ProfileRepository {
  Future<ProfileEntity> getCurrentUserProfile();

  Future<void> logout();

  Future<String> uploadProfilePicture(File imageFile, String userId);
}
