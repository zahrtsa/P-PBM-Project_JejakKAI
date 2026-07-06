import '../repositories/barang_repository.dart';
import '../entities/barang_entity.dart';
import 'package:jejakkai/global_libraries.dart';

class GetAllBarangUseCase {
  final BarangRepository repository;
  GetAllBarangUseCase(this.repository);

  Future<List<BarangEntity>> call() async {
    return await repository.getAllBarangTemuan();
  }
}
