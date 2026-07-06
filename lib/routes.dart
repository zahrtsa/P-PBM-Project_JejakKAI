import 'package:flutter/material.dart';
import 'package:jejakkai/global_libraries.dart';

class AppRoutes {
  // --- AUTH ROUTES ---
  static const String login = '/login';
  static const String register = '/register';

  // --- DASHBOARD / MAIN LAYOUT ROUTES ---
  static const String mainLayoutPenumpang = '/main_layout_penumpang';
  static const String mainLayoutPetugas = '/main_layout_petugas';

  // --- BARANG FEATURE ROUTES ---
  static const String allBarang = '/all_barang';
  static const String detailBarang = '/detail_barang';
  static const String riwayatKlaim = '/riwayat_klaim';
  static const String detailRiwayatKlaim = '/detail_riwayat_klaim';
  static const String verifikasiIdentitas = '/verifikasi_identitas';

  // Halaman Sukses Global & Kelola Barang Petugas
  static const String successResult = '/success-result';
  static const String tambahBarangPetugas = '/tambah_barang_petugas';

  // --- LAPORAN FEATURE ROUTES ---
  static const String addLaporan = '/add_laporan';
  static const String riwayatLaporan = '/riwayat_laporan';
  static const String riwayatLaporanPetugas = '/riwayat_laporan_petugas';
  static const String detailLaporanPetugas = '/detail_laporan_petugas';

  // --- PROFILE ROUTES ---
  static const String profile = '/profile';
  static const String editProfile = '/edit_profile';

  // 1. Map Routing untuk halaman murni statis
  static Map<String, WidgetBuilder> routes = {
    login: (context) => const LoginPage(),
    register: (context) => const RegisterPage(),
    mainLayoutPenumpang: (context) => const MainLayoutPenumpang(),
    mainLayoutPetugas: (context) => const MainLayoutPetugas(),
    allBarang: (context) => const AllBarangPage(),
    riwayatKlaim: (context) => const RiwayatKlaimPage(),
    tambahBarangPetugas: (context) => const TambahBarangPage(),
    addLaporan: (context) => const AddLaporanPage(),
    riwayatLaporan: (context) => const RiwayatLaporanPage(),
    riwayatLaporanPetugas: (context) => const RiwayatLaporanPetugasPage(),
    profile: (context) => const ProfilePage(),
    editProfile: (context) => const EditProfilePage(),
  };

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case detailBarang:
        if (settings.arguments is BarangEntity) {
          final barangData = settings.arguments as BarangEntity;
          return MaterialPageRoute(
            settings: settings,
            builder: (context) => DetailBarangPage(barang: barangData),
          );
        }
        return MaterialPageRoute(
          builder: (context) => const Scaffold(
            body: Center(child: Text('Data barang tidak ditemukan')),
          ),
        );

      case detailLaporanPetugas:
        if (settings.arguments is LaporanEntity) {
          final laporanData = settings.arguments as LaporanEntity;
          return MaterialPageRoute(
            settings: settings,
            builder: (context) =>
                DetailLaporanPetugasPage(laporan: laporanData),
          );
        }
        return MaterialPageRoute(
          builder: (context) => const Scaffold(
            body: Center(child: Text('Data laporan tidak valid')),
          ),
        );

      case detailRiwayatKlaim:
        if (settings.arguments is Map<String, dynamic>) {
          final item = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            settings: settings,
            builder: (context) => DetailRiwayatKlaimPage(item: item),
          );
        }
        return MaterialPageRoute(
          builder: (context) => const Scaffold(
            body: Center(child: Text('Data riwayat klaim tidak ditemukan')),
          ),
        );

      case verifikasiIdentitas:
        if (settings.arguments is Map<String, dynamic>) {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            settings: settings,
            builder: (context) => VerifikasiIdentitasPage(
              itemId: args['itemId'] ?? '',
              namaLengkapUser: args['namaLengkapUser'] ?? '',
            ),
          );
        }
        return MaterialPageRoute(
          builder: (context) => const Scaffold(
            body: Center(
              child: Text('Gagal memuat formulir verifikasi identitas'),
            ),
          ),
        );

      case successResult:
        if (settings.arguments is Map<String, dynamic>) {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            settings: settings,
            builder: (context) => SuccessResultPage(
              type: args['type'],
              generatedId: args['generatedId'] ?? '',
            ),
          );
        }
        return MaterialPageRoute(
          builder: (context) => const Scaffold(
            body: Center(child: Text('Gagal memuat halaman sukses')),
          ),
        );

      default:
        return null;
    }
  }
}
