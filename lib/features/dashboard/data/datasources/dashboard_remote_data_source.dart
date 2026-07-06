import 'package:supabase_flutter/supabase_flutter.dart';

abstract class DashboardRemoteDataSource {
  Future<List<Map<String, dynamic>>> getLatestBarangTemuan();
}

class DashboardRemoteDataSourceImpl implements DashboardRemoteDataSource {
  final SupabaseClient supabase;

  DashboardRemoteDataSourceImpl(this.supabase);

  @override
  Future<List<Map<String, dynamic>>> getLatestBarangTemuan() async {
    final List<dynamic> response = await supabase
        .from('found_items')
        .select('*')
        .order('created_at', ascending: false)
        .limit(5);

    return List<Map<String, dynamic>>.from(response);
  }
}
