import 'package:jejakkai/global_libraries.dart';

class GetLatestBarangTemuan {
  final DashboardRepository repository;

  GetLatestBarangTemuan(this.repository);

  Future<List<BarangEntity>> call() async {
    return await repository.getLatestBarangTemuan();
  }
}
