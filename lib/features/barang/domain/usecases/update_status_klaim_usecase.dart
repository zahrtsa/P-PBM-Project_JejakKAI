import 'package:jejakkai/global_libraries.dart';

class UpdateStatusKlaimUseCase {
  final ClaimRepository repository;

  UpdateStatusKlaimUseCase(this.repository);

  Future<void> call(String claimId, String status) async {
    return await repository.updateStatusKlaim(claimId, status);
  }
}
