import 'package:jejakkai/global_libraries.dart';

class HapusBarangUseCase {
  final BarangRepository repository;

  HapusBarangUseCase(this.repository);

  Future<void> execute(String id) async {
    return await repository.hapusBarangTemuan(id);
  }
}
