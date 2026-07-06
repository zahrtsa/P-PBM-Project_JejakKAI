import 'package:jejakkai/global_libraries.dart';

class GetRiwayatLaporanUsecase {
  final LaporanRepository repository;

  GetRiwayatLaporanUsecase(this.repository);

  Future<List<LaporanEntity>> call() async {
    return await repository.getRiwayatLaporan();
  }
}
