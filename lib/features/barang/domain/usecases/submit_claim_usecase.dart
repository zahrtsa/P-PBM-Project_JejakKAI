import 'dart:io';
import 'package:jejakkai/global_libraries.dart';

class SubmitClaimUseCase {
  final ClaimRepository repository;

  SubmitClaimUseCase(this.repository);

  Future<void> call({
    required String itemId,
    required String nikKlaim,
    required String noHpKlaim,
    required File fotoBukti,
  }) async {
    return await repository.submitClaim(
      itemId: itemId,
      nikKlaim: nikKlaim,
      noHpKlaim: noHpKlaim,
      fotoBukti: fotoBukti,
    );
  }
}
