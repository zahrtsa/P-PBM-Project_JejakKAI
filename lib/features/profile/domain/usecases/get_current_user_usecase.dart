import 'package:jejakkai/global_libraries.dart';

class GetCurrentUserUsecase {
  final ProfileRepository repository;

  GetCurrentUserUsecase(this.repository);

  Future<ProfileEntity> call() async {
    return await repository.getCurrentUserProfile();
  }
}
