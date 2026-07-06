import 'package:jejakkai/global_libraries.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<void> register({
    required String email,
    required String password,
    required String namaLengkap,
    required String role,
  }) async {
    final cleanEmail = email.trim().replaceAll(' ', '');
    final cleanPassword = password.trim();

    await remoteDataSource.signUp(
      email: cleanEmail,
      password: cleanPassword,
      namaLengkap: namaLengkap.trim(),
      role: role,
    );
  }

  @override
  Future<UserEntity> login({
    required String email,
    required String password,
    required String selectedRole,
  }) async {
    final cleanEmail = email.trim().replaceAll(' ', '');
    final cleanPassword = password.trim();

    final response = await remoteDataSource.signInWithPassword(
      email: cleanEmail,
      password: cleanPassword,
    );

    if (response.user == null) {
      throw const AuthException('User tidak ditemukan.');
    }

    final profile = await remoteDataSource.getUserProfile(response.user!.id);
    final String roleDariDatabase = profile['role'] ?? 'penumpang';

    // 3. Validasi Role
    if (roleDariDatabase.trim().toLowerCase() !=
        selectedRole.trim().toLowerCase()) {
      await remoteDataSource.signOut();
      throw AuthException(
        'Akses Ditolak: Anda terdaftar sebagai $roleDariDatabase, bukan $selectedRole.',
      );
    }

    final userMap = Map<String, dynamic>.from(profile);
    userMap['email'] = response.user!.email ?? cleanEmail;

    final userModel = UserModel.fromJson(userMap);

    return userModel;
  }

  @override
  Future<void> logout() async {
    await remoteDataSource.signOut();
  }
}
