import 'package:jejakkai/global_libraries.dart';

class LogoutUsecase {
  final ProfileRepository repository;

  LogoutUsecase(this.repository);

  Future<void> call() async {
    return await repository.logout();
  }
}
