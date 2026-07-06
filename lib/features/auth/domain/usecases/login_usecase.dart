import 'package:jejakkai/global_libraries.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<UserEntity> execute({
    required String email,
    required String password,
    required String selectedRole,
  }) async {
    return await repository.login(
      email: email,
      password: password,
      selectedRole: selectedRole,
    );
  }
}
