import 'package:jejakkai/global_libraries.dart';

class GetAllKlaimMasukUseCase {
  final ClaimRepository repository;

  GetAllKlaimMasukUseCase(this.repository);

  Future<List<ClaimEntity>> call() async {
    return await repository.getAllKlaimMasuk();
  }
}
