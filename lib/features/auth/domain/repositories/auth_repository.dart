import 'package:jejakkai/features/auth/domain/entities/user_entity.dart';
import 'package:jejakkai/global_libraries.dart';

abstract class AuthRepository {
  Future<UserEntity> login({
    required String email,
    required String password,
    required String selectedRole,
  });

  Future<void> register({
    required String email,
    required String password,
    required String namaLengkap,
    required String role,
  });
}
