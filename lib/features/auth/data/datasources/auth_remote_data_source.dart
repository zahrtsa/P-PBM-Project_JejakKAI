import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponse> signUp({
    required String email,
    required String password,
    required String namaLengkap,
    required String role,
  });
  Future<AuthResponse> signInWithPassword({
    required String email,
    required String password,
  });
  Future<Map<String, dynamic>> getUserProfile(String userId);
  Future<void> signOut();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final SupabaseClient supabaseClient;

  AuthRemoteDataSourceImpl(this.supabaseClient);

  @override
  Future<AuthResponse> signUp({
    required String email,
    required String password,
    required String namaLengkap,
    required String role,
  }) async {
    return await supabaseClient.auth.signUp(
      email: email,
      password: password,
      data: {'nama_lengkap': namaLengkap, 'role': role},
    );
  }

  @override
  Future<AuthResponse> signInWithPassword({
    required String email,
    required String password,
  }) async {
    return await supabaseClient.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<Map<String, dynamic>> getUserProfile(String userId) async {
    return await supabaseClient
        .from('profiles')
        .select('role')
        .eq('id', userId)
        .single();
  }

  @override
  Future<void> signOut() async {
    await supabaseClient.auth.signOut();
  }
}
