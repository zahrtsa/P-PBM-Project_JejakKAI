import 'package:supabase_flutter/supabase_flutter.dart';

class AppSupabaseClient {
  static SupabaseClient get client => Supabase.instance.client;

  static User? get currentUser => Supabase.instance.client.auth.currentUser;
}
