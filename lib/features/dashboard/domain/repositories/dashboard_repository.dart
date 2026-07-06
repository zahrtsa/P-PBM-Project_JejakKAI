import 'package:jejakkai/global_libraries.dart';

abstract class DashboardRepository {
  Future<List<BarangEntity>> getLatestBarangTemuan();
}
