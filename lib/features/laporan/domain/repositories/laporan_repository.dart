import 'dart:io';
import 'package:jejakkai/global_libraries.dart';

abstract class LaporanRepository {
  Future<List<LaporanEntity>> getRiwayatLaporan();

  Future<void> createLaporan(LaporanEntity laporan, File? imageFile);
  Future<void> deleteLaporan(String id);

  Future<void> updateLaporan(LaporanEntity laporan, File? imageFile); //

  Future<void> updateStatusLaporan(String id, String statusBaru);
}
