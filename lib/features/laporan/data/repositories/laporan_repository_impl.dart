import 'dart:io';
import 'package:jejakkai/global_libraries.dart';

class LaporanRepositoryImpl implements LaporanRepository {
  final LaporanRemoteDataSource remoteDataSource;

  LaporanRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<LaporanEntity>> getRiwayatLaporan() async {
    return await remoteDataSource.getRiwayatLaporan();
  }

  @override
  Future<void> createLaporan(LaporanEntity laporan, File? imageFile) async {
    String? finalImageUrl = laporan.imageUrl;

    if (imageFile != null) {
      finalImageUrl = await remoteDataSource.uploadLaporanImage(imageFile);
    }

    final model = LaporanModel(
      id: laporan.id,
      userId: laporan.userId,
      nomorLaporan: laporan.nomorLaporan,
      title: laporan.title,
      category: laporan.category,
      locationType: laporan.locationType,
      station: laporan.station,
      routeFrom: laporan.routeFrom,
      routeTo: laporan.routeTo,
      specificArea: laporan.specificArea,
      incidentTime: laporan.incidentTime,
      reporterName: laporan.reporterName,
      whatsapp: laporan.whatsapp,
      description: laporan.description,
      status: laporan.status,
      imageUrl: finalImageUrl,
      createdAt: laporan.createdAt,
    );
    return await remoteDataSource.createLaporan(model);
  }

  @override
  Future<void> updateLaporan(LaporanEntity laporan, File? imageFile) async {
    String? finalImageUrl = laporan.imageUrl;

    if (imageFile != null) {
      finalImageUrl = await remoteDataSource.uploadLaporanImage(imageFile);
    }

    final model = LaporanModel(
      id: laporan.id,
      userId: laporan.userId,
      nomorLaporan: laporan.nomorLaporan,
      title: laporan.title,
      category: laporan.category,
      locationType: laporan.locationType,
      station: laporan.station,
      routeFrom: laporan.routeFrom,
      routeTo: laporan.routeTo,
      specificArea: laporan.specificArea,
      incidentTime: laporan.incidentTime,
      reporterName: laporan.reporterName,
      whatsapp: laporan.whatsapp,
      description: laporan.description,
      status: laporan.status,
      imageUrl: finalImageUrl,
      createdAt: laporan.createdAt,
    );
    return await remoteDataSource.updateLaporan(model);
  }

  @override
  Future<void> deleteLaporan(String id) async {
    return await remoteDataSource.deleteLaporan(id);
  }

  @override
  Future<void> updateStatusLaporan(String id, String statusBaru) async {
    return await remoteDataSource.updateStatusLaporan(id, statusBaru);
  }
}
