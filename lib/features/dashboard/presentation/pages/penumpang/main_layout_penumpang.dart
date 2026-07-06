import 'package:flutter/material.dart';
import 'package:jejakkai/global_libraries.dart';

class MainLayoutPenumpang extends StatefulWidget {
  const MainLayoutPenumpang({super.key});

  static final GlobalKey<NavigatorState> homeNavigatorKey =
      GlobalKey<NavigatorState>();
  static final GlobalKey<NavigatorState> laporanNavigatorKey =
      GlobalKey<NavigatorState>();
  static final GlobalKey<NavigatorState> barangNavigatorKey =
      GlobalKey<NavigatorState>();

  // Membuka halaman detail di dalam Navigator tab yang sedang aktif
  static void bukaDetailBarangLokal(BuildContext context, Widget detailPage) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => detailPage));
  }

  static void pindahKeTabBarang(BuildContext context) {
    // 1. Ubah tab aktif ke indeks 2 (Riwayat Klaim / Barang) via BLoC
    context.read<DashboardBloc>().add(const ChangeTabEvent(2));

    barangNavigatorKey.currentState?.popUntil((route) => route.isFirst);
  }

  @override
  State<MainLayoutPenumpang> createState() => _MainLayoutPenumpangState();
}

class _MainLayoutPenumpangState extends State<MainLayoutPenumpang> {
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    context.read<DashboardBloc>().add(const ChangeTabEvent(0));
    _pages = [
      Navigator(
        key: MainLayoutPenumpang.homeNavigatorKey,
        onGenerateRoute: (routeSettings) =>
            MaterialPageRoute(builder: (context) => const HomePenumpangPage()),
      ),
      Navigator(
        key: MainLayoutPenumpang.laporanNavigatorKey,
        onGenerateRoute: (routeSettings) =>
            MaterialPageRoute(builder: (context) => const RiwayatLaporanPage()),
      ),
      Navigator(
        key: MainLayoutPenumpang.barangNavigatorKey,
        onGenerateRoute: (routeSettings) =>
            MaterialPageRoute(builder: (context) => const RiwayatKlaimPage()),
      ),
      const ProfilePage(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: const Color(0xFFF8F9FA),
          extendBody: true,
          body: IndexedStack(index: state.tabIndex, children: _pages),
          bottomNavigationBar: CustomNavBar(
            currentIndex: state.tabIndex,
            onTap: (index) {
              if (index == state.tabIndex) {
                if (index == 0) {
                  MainLayoutPenumpang.homeNavigatorKey.currentState?.popUntil(
                    (r) => r.isFirst,
                  );
                }
                if (index == 1) {
                  MainLayoutPenumpang.laporanNavigatorKey.currentState
                      ?.popUntil((r) => r.isFirst);
                }
                if (index == 2) {
                  MainLayoutPenumpang.barangNavigatorKey.currentState?.popUntil(
                    (r) => r.isFirst,
                  );
                }
              } else {
                context.read<DashboardBloc>().add(ChangeTabEvent(index));
              }
            },
          ),
        );
      },
    );
  }
}
