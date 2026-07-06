import 'dart:io';
import 'package:jejakkai/global_libraries.dart';

class CreateLaporanUsecase {
  final LaporanRepository repository;

  CreateLaporanUsecase(this.repository);

  Future<void> call(LaporanEntity laporan, File? imageFile) async {
    return await repository.createLaporan(laporan, imageFile);
  }
}
