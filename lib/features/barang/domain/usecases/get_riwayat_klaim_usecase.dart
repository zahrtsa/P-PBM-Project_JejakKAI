import 'package:jejakkai/global_libraries.dart';

class GetRiwayatKlaimUseCase {
  final ClaimRepository repository;

  GetRiwayatKlaimUseCase(this.repository);

  Future<List<Map<String, dynamic>>> call() async {
    return await repository.getRiwayatKlaim();
  }
}
