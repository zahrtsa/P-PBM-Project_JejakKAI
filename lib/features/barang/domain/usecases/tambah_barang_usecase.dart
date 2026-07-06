import 'package:jejakkai/global_libraries.dart';

class TambahBarangUseCase {
  final BarangRepository repository;

  TambahBarangUseCase(this.repository);

  Future<void> execute(Map<String, dynamic> barangData) async {
    return await repository.tambahBarangTemuan(barangData);
  }
}
