import 'package:jejakkai/global_libraries.dart';

class MainLayoutPetugas extends StatefulWidget {
  const MainLayoutPetugas({super.key});

  static void bukaDetailLokal(BuildContext context, Widget detailPage) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => detailPage));
  }

  static void pindahKeTabKelolaBarang(BuildContext context) {
    final state = context.findAncestorStateOfType<_MainLayoutPetugasState>();
    if (state != null) {
      state.setState(() {
        state._currentIndex = 2;
      });
      state._kelolaBarangNavigatorKey.currentState?.popUntil(
        (route) => route.isFirst,
      );
    }
  }

  @override
  State<MainLayoutPetugas> createState() => _MainLayoutPetugasState();
}

class _MainLayoutPetugasState extends State<MainLayoutPetugas> {
  int _currentIndex = 0;

  final GlobalKey<NavigatorState> _homePetugasNavigatorKey =
      GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> _verifikasiLaporanNavigatorKey =
      GlobalKey<NavigatorState>();
  final GlobalKey<NavigatorState> _kelolaBarangNavigatorKey =
      GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      // Index 0: Tab Beranda Petugas
      Navigator(
        key: _homePetugasNavigatorKey,
        onGenerateRoute: (routeSettings) {
          return MaterialPageRoute(
            builder: (context) => const HomePetugasPage(),
          );
        },
      ),

      Navigator(
        key: _verifikasiLaporanNavigatorKey,
        onGenerateRoute: (routeSettings) {
          return MaterialPageRoute(
            builder: (context) => const RiwayatLaporanPetugasPage(),
          );
        },
      ),
      Navigator(
        key: _kelolaBarangNavigatorKey,
        onGenerateRoute: (routeSettings) {
          return MaterialPageRoute(
            builder: (context) => const KelolaBarangPage(),
          );
        },
      ),

      const ProfilePage(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      extendBody: true,

      body: IndexedStack(index: _currentIndex, children: pages),

      bottomNavigationBar: CustomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          if (index == 0 && _currentIndex == 0) {
            _homePetugasNavigatorKey.currentState?.popUntil(
              (route) => route.isFirst,
            );
          } else if (index == 1 && _currentIndex == 1) {
            _verifikasiLaporanNavigatorKey.currentState?.popUntil(
              (route) => route.isFirst,
            );
          } else if (index == 2 && _currentIndex == 2) {
            _kelolaBarangNavigatorKey.currentState?.popUntil(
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
