import 'package:flutter/material.dart';
import 'package:jejakkai/features/profile/presentation/profile_page.dart';
import '../../../../../core/utils/custom_navbar.dart';
import 'home_penumpang_page.dart';
import '../../barang/presentation/riwayat_klaim_page.dart';
import '../../laporan/presentation/riwayat_laporan_page.dart'; // 1. SUDAH DI-IMPORT

class MainLayoutPenumpang extends StatefulWidget {
  const MainLayoutPenumpang({super.key});

  // ===========================================================================
  // FUNGSI NAVIGASI GLOBAL (ANTI CRASH / AMAN)
  // ===========================================================================

  /// Fungsi aman untuk membuka halaman detail langsung di dalam tab yang sedang aktif
  /// tanpa merusak atau menghilangkan CustomNavBar.
  static void bukaDetailBarangLokal(BuildContext context, Widget detailPage) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => detailPage));
  }

  /// Fungsi untuk memaksa pindah tab langsung ke halaman riwayat klaim barang (Tab Index 2)
  static void pindahKeTabBarang(BuildContext context) {
    final state = context.findAncestorStateOfType<_MainLayoutPenumpangState>();
    if (state != null) {
      state.setState(() {
        state._currentIndex = 2;
      });
      // Reset tumpukan page di tab barang ke halaman paling depan (RiwayatKlaimPage)
      state._barangNavigatorKey.currentState?.popUntil(
        (route) => route.isFirst,
      );
    }
  }

  @override
  State<MainLayoutPenumpang> createState() => _MainLayoutPenumpangState();
}

class _MainLayoutPenumpangState extends State<MainLayoutPenumpang> {
  // Index aktif awal (0 = Beranda)
  int _currentIndex = 0;

  // Remote control navigasi lokal untuk masing-masing tab
  final GlobalKey<NavigatorState> _homeNavigatorKey =
      GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> _laporanNavigatorKey =
      GlobalKey<NavigatorState>(); // 2. TAMBAH KEY UNTUK LAPORAN
  final GlobalKey<NavigatorState> _barangNavigatorKey =
      GlobalKey<NavigatorState>();

  // DAFTAR HALAMAN: Semua tab utama dibungkus Navigator lokal agar navbar tetap stay
  late final List<Widget> _pages = [
    // Index 0: Tab Beranda (Dibungkus Navigator Lokal)
    Navigator(
      key: _homeNavigatorKey,
      onGenerateRoute: (routeSettings) {
        return MaterialPageRoute(
          builder: (context) => const HomePenumpangPage(),
        );
      },
    ),

    // Index 1: Tab Laporan (3. SEKARANG SUDAH DIHUBUNGKAN KE RIWAYAT LAPORAN PAGE)
    Navigator(
      key: _laporanNavigatorKey,
      onGenerateRoute: (routeSettings) {
        return MaterialPageRoute(
          builder: (context) => const RiwayatLaporanPage(),
        );
      },
    ),

    // Index 2: Tab Barang Temuan (Mulai awal di RiwayatKlaimPage)
    Navigator(
      key: _barangNavigatorKey,
      onGenerateRoute: (routeSettings) {
        return MaterialPageRoute(
          builder: (context) => const RiwayatKlaimPage(),
        );
      },
    ),

    // Index 3: Tab Profile
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),

      // extendBody: true membuat body aplikasi melar sampai ke bawah navbar melayang Anda
      extendBody: true,

      // BODY: Menggunakan IndexedStack agar status scroll/data tidak ter-reset saat pindah tab
      body: IndexedStack(index: _currentIndex, children: _pages),

      // BOTTOM NAVIGATION: Memanggil widget CustomNavBar kustom Anda
      bottomNavigationBar: CustomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          // Fitur Premium UX: Jika user mengklik ulang ikon tab yang sedang aktif,
          // otomatis reset halaman di dalam tab tersebut ke halaman utamanya (Back ke awal).
          if (index == 0 && _currentIndex == 0) {
            _homeNavigatorKey.currentState?.popUntil((route) => route.isFirst);
          } else if (index == 1 && _currentIndex == 1) {
            // 4. MENAMBAHKAN FITUR RESET UNTUK TAB LAPORAN JUGA
            _laporanNavigatorKey.currentState?.popUntil(
              (route) => route.isFirst,
            );
          } else if (index == 2 && _currentIndex == 2) {
            _barangNavigatorKey.currentState?.popUntil(
              (route) => route.isFirst,
            );
          }

          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
