import 'package:jejakkai/global_libraries.dart';

class DeleteLaporanUsecase {
  final LaporanRepository repository;

  DeleteLaporanUsecase(this.repository);

  Future<void> call(String id) async {
    return await repository.deleteLaporan(id);
  }
}
