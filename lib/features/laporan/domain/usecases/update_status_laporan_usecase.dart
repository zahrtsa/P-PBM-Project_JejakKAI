import 'package:jejakkai/global_libraries.dart';

class UpdateStatusLaporanUsecase {
  final LaporanRepository repository;

  UpdateStatusLaporanUsecase(this.repository);

  Future<void> call(String id, String statusBaru) async {
    return await repository.updateStatusLaporan(id, statusBaru);
  }
}
