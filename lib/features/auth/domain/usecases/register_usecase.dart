import '../repositories/auth_repository.dart';
import 'package:jejakkai/global_libraries.dart';

class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<void> execute({
    required String email,
    required String password,
    required String namaLengkap,
    required String role,
  }) async {
    await repository.register(
      email: email,
      password: password,
      namaLengkap: namaLengkap,
      role: role,
    );
  }
}
