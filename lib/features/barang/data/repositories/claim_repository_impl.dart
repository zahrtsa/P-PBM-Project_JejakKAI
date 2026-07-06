import 'dart:io';
import 'package:jejakkai/global_libraries.dart';

class ClaimRepositoryImpl implements ClaimRepository {
  final ClaimRemoteDataSource remoteDataSource;

  ClaimRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Map<String, dynamic>>> getRiwayatKlaim() async {
    try {
      return await remoteDataSource.getRiwayatKlaim();
    } catch (e) {
      throw Exception('Gagal memuat riwayat klaim di repository layer: $e');
    }
  }

  @override
  Future<List<ClaimEntity>> getAllKlaimMasuk() async {
    try {
      final listModel = await remoteDataSource.getAllKlaimMasuk();
      return listModel.map((model) => model).toList();
    } catch (e) {
      throw Exception('Gagal memuat klaim masuk di repository layer: $e');
    }
  }

  @override
  Future<void> updateStatusKlaim(String claimId, String status) async {
    try {
      await remoteDataSource.updateStatusKlaim(claimId, status);
    } catch (e) {
      throw Exception('Gagal memperbarui status klaim di repository layer: $e');
    }
  }

  @override
  Future<void> submitClaim({
    required String itemId,
    required String nikKlaim,
    required String noHpKlaim,
    required File fotoBukti,
  }) async {
    try {
      await remoteDataSource.submitClaim(
        itemId: itemId,
        nikKlaim: nikKlaim,
        noHpKlaim: noHpKlaim,
        fotoBukti: fotoBukti,
      );
    } catch (e) {
      throw Exception('Gagal mengajukan klaim di repository layer: $e');
    }
  }
}
