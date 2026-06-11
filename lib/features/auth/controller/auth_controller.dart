import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthController {
  final SupabaseClient _supabase = Supabase.instance.client;

  // 1. FUNGSI DAFTAR
  Future<void> register({
    required BuildContext context,
    required String email,
    required String password,
    required String namaLengkap,
    required String role,
  }) async {
    try {
      final cleanEmail = email.trim().replaceAll(' ', '');
      final cleanPassword = password.trim();

      final AuthResponse response = await _supabase.auth.signUp(
        email: cleanEmail,
        password: cleanPassword,
        data: {'nama_lengkap': namaLengkap.trim(), 'role': role},
      );

      if (response.user != null) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Registrasi Berhasil!'),
              backgroundColor: Colors.green,
            ),
          );
          // NOTE: Navigator ke login dihapus dari sini, karena sudah ditangani
          // secara elegan oleh tombol "MASUK SEKARANG" di pop-up RegisterPage kamu.
        }
      }
    } on AuthException catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal Daftar: ${error.message}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // 2. FUNGSI LOGIN (Mengambil data terupdate dari tabel Profiles)
  Future<void> login({
    required BuildContext context,
    required String email,
    required String password,
    required String selectedRole,
  }) async {
    try {
      final cleanEmail = email.trim().replaceAll(' ', '');
      final cleanPassword = password.trim();

      // Pintu 1: Autentikasi akun ke Supabase Auth
      final AuthResponse response = await _supabase.auth.signInWithPassword(
        email: cleanEmail,
        password: cleanPassword,
      );

      if (response.user != null) {
        final String userId = response.user!.id;

        // Pintu 2: AMBIL ROLE TERUPDATE LANGSUNG DARI TABEL PUBLIC.PROFILES
        final dataProfil = await _supabase
            .from('profiles')
            .select('role')
            .eq('id', userId)
            .single();

        // Ambil nilai role dari database, jika null default ke 'penumpang'
        final String roleDariDatabase = dataProfil['role'] ?? 'penumpang';

        if (context.mounted) {
          // Validasi kecocokan role pilihan di UI dengan role asli di database
          if (roleDariDatabase.trim().toLowerCase() !=
              selectedRole.trim().toLowerCase()) {
            await _supabase.auth
                .signOut(); // Putus sesi login karena role tidak sesuai
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Akses Ditolak: Anda terdaftar sebagai $roleDariDatabase, bukan $selectedRole.',
                ),
                backgroundColor: Colors.orange.shade800,
              ),
            );
            return;
          }

          // Arahkan ke halaman sesuai hak akses yang valid dari database
          if (roleDariDatabase == 'petugas') {
            Navigator.pushReplacementNamed(context, '/home_petugas');
          } else {
            // Disesuaikan kembali dengan nama route halaman penumpangmu
            Navigator.pushReplacementNamed(context, '/home_penumpang');
          }
        }
      }
    } on AuthException catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Login Gagal: ${error.message}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Terjadi kendala sistem: ${e.toString()}'),
            backgroundColor: Colors.grey.shade900,
          ),
        );
      }
    }
  }
}
