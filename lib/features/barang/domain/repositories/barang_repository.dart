import 'package:jejakkai/global_libraries.dart';

abstract class BarangRepository {
  Future<List<BarangEntity>> getAllBarangTemuan();

  Future<void> tambahBarangTemuan(Map<String, dynamic> barangData);
  Future<void> hapusBarangTemuan(String id);
  Future<void> updateBarangTemuan(String id, Map<String, dynamic> barangData);
}
