import 'dart:io';

import 'package:jejakkai/global_libraries.dart';

abstract class ClaimRepository {
  Future<List<Map<String, dynamic>>> getRiwayatKlaim();
  Future<List<ClaimEntity>> getAllKlaimMasuk();
  Future<void> updateStatusKlaim(String claimId, String status);

  Future<void> submitClaim({
    required String itemId,
    required String nikKlaim,
    required String noHpKlaim,
    required File fotoBukti,
  });
}
