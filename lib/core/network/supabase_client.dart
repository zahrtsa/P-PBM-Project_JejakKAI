import 'package:supabase_flutter/supabase_flutter.dart';

class AppSupabaseClient {
  // Menyediakan satu instance client utama yang bisa ditarik di controller mana pun
  static SupabaseClient get client => Supabase.instance.client;

  // Helper shortcut untuk mengecek apakah ada user yang sedang login saat ini
  static User? get currentUser => Supabase.instance.client.auth.currentUser;
}
