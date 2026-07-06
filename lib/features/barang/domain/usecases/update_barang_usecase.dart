import 'package:jejakkai/global_libraries.dart';

class UpdateBarangUseCase {
  final BarangRepository repository;

  UpdateBarangUseCase(this.repository);

  Future<void> execute(String id, Map<String, dynamic> barangData) async {
    return await repository.updateBarangTemuan(id, barangData);
  }
}
