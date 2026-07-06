import 'dart:io';
import 'package:jejakkai/global_libraries.dart';

class UpdateLaporanUsecase {
  final LaporanRepository repository;

  UpdateLaporanUsecase(this.repository);

  Future<void> call(LaporanEntity laporan, File? imageFile) async {
    return await repository.updateLaporan(laporan, imageFile);
  }
}
