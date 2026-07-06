import 'package:jejakkai/global_libraries.dart';
import 'package:jejakkai/routes.dart';

class HomePenumpangPage extends StatefulWidget {
  const HomePenumpangPage({super.key});

  @override
  State<HomePenumpangPage> createState() => _HomePenumpangPageState();
}

class _HomePenumpangPageState extends State<HomePenumpangPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<DashboardBloc>().add(LoadDashboardDataEvent());
        context.read<ProfileBloc>().add(LoadProfileEvent());

        context.read<LaporanBloc>().add(LoadRiwayatLaporanEvent());
        context.read<BarangBloc>().add(LoadAllBarangEvent());
        context.read<ClaimBloc>().add(FetchRiwayatKlaimEvent());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FA),
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<DashboardBloc>().add(LoadDashboardDataEvent());
          context.read<ProfileBloc>().add(LoadProfileEvent());
          context.read<LaporanBloc>().add(LoadRiwayatLaporanEvent());
          context.read<BarangBloc>().add(LoadAllBarangEvent());
          context.read<ClaimBloc>().add(FetchRiwayatKlaimEvent());
        },
        color: AppColors.primaryBlue,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            // ==========================================
            // HEADER & KARTU STATISTIK (QUICK INFO)
            // ==========================================
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BlocBuilder<ProfileBloc, ProfileState>(
                    builder: (context, profileState) {
                      String namaUser = 'Pengguna JejakKAI';
                      String? fotoUrl;

                      if (profileState is ProfileLoadedState) {
                        namaUser = profileState.user.namaLengkap;
                        fotoUrl = profileState.user.fotoUrl;
                      }

                      return Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.only(
                              top: 65,
                              left: 24,
                              right: 24,
                              bottom: 80,
                            ),
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [Color(0xFF1E3A8A), Color(0xFF2563EB)],
                              ),
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(32),
                                bottomRight: Radius.circular(32),
                              ),
                            ),
                            child: Stack(
                              children: [
                                Positioned(
                                  top: -40,
                                  right: -30,
                                  child: Container(
                                    width: 150,
                                    height: 150,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white24,
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [
                                    Container(
                                      width: 58,
                                      height: 58,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withAlpha(38),
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white30,
                                          width: 2,
                                        ),
                                        image:
                                            (fotoUrl != null &&
                                                fotoUrl.isNotEmpty)
                                            ? DecorationImage(
                                                image: NetworkImage(fotoUrl),
                                                fit: BoxFit.cover,
                                              )
                                            : null,
                                      ),
                                      child:
                                          (fotoUrl == null || fotoUrl.isEmpty)
                                          ? const Icon(
                                              SolarIconsOutline.user,
                                              color: Colors.white,
                                              size: 28,
                                            )
                                          : null,
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Welcome Back!',
                                            style: TextStyle(
                                              color: Colors.white70,
                                              fontSize: 13,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            namaUser,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 22,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          const Text(
                                            'Temukan barangmu lebih cepat',
                                            style: TextStyle(
                                              color: Colors.white70,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          Positioned(
                            bottom: -35,
                            left: 20,
                            right: 20,
                            child: Builder(
                              builder: (context) {
                                final laporanState = context
                                    .watch<LaporanBloc>()
                                    .state;
                                final barangState = context
                                    .watch<BarangBloc>()
                                    .state;
                                final claimState = context
                                    .watch<ClaimBloc>()
                                    .state;

                                int laporanAktifCount = 0;
                                int barangDitemukanCount = 0;
                                int menungguKlaimCount = 0;

                                if (laporanState is RiwayatLaporanLoadedState) {
                                  laporanAktifCount = laporanState
                                      .riwayatLaporan
                                      .where(
                                        (laporan) =>
                                            laporan.status.toLowerCase() ==
                                            'diproses',
                                      )
                                      .length;
                                }

                                if (barangState is BarangLoadedState) {
                                  barangDitemukanCount =
                                      barangState.allBarang.length;
                                }

                                if (claimState is RiwayatKlaimLoaded) {
                                  menungguKlaimCount = claimState.riwayat
                                      .where(
                                        (klaim) =>
                                            klaim['status']
                                                    ?.toString()
                                                    .toLowerCase() ==
                                                'menunggu klaim' ||
                                            klaim['status']
                                                    ?.toString()
                                                    .toLowerCase() ==
                                                'diproses',
                                      )
                                      .length;
                                }

                                return StatCardPenumpang(
                                  laporanAktif: laporanAktifCount,
                                  barangDitemukan: barangDitemukanCount,
                                  menungguKlaim: menungguKlaimCount,
                                );
                              },
                            ),
                          ),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 55),

                  // ==========================================
                  // SEKSI AKSI CEPAT & BANNER INFORMASI
                  // ==========================================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Aksi Cepat',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryBlue,
                          ),
                        ),
                        const SizedBox(height: 14),
                        QuickActionPenumpang(
                          title: "Laporkan Kehilangan",
                          subtitle: "Buat laporan kehilangan barang",
                          icon: SolarIconsBold.fileText,
                          color: AppColors.primaryOrange,
                          onTap: () {
                            Navigator.of(
                              context,
                              rootNavigator: true,
                            ).pushNamed(AppRoutes.addLaporan);
                          },
                        ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.2),
                        const SizedBox(height: 12),
                        QuickActionPenumpang(
                          title: "Cek Barang Temuan",
                          subtitle: "Lihat daftar barang ditemukan",
                          icon: SolarIconsBold.box,
                          color: const Color(0xFFEEF2FF),
                          iconColor: const Color(0xFF2563EB),
                          textColor: const Color(0xFF2563EB),
                          onTap: () {
                            Navigator.of(
                              context,
                              rootNavigator: true,
                            ).pushNamed(AppRoutes.allBarang);
                          },
                        ).animate().fadeIn(delay: 250.ms).slideY(begin: 0.2),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFEDF2F7)),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.primaryOrange.withAlpha(25),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              SolarIconsOutline.infoCircle,
                              color: AppColors.primaryOrange,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 14),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Kehilangan Barang?',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                    color: AppColors.primaryBlue,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Jangan panik, segera buat laporan detail melalui menu di atas.',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Color(0xFF718096),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Penemuan Barang Terbaru',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryBlue,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(
                              context,
                              rootNavigator: true,
                            ).pushNamed(AppRoutes.allBarang);
                          },
                          child: const Text(
                            'Lihat Semua',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryOrange,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),
                ],
              ),
            ),

            // ==========================================
            // DYNAMIC LIST PENEMUAN BARANG TERBARU
            // ==========================================
            BlocBuilder<DashboardBloc, DashboardState>(
              builder: (context, state) {
                if (state is DashboardLoading) {
                  return const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 40),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primaryBlue,
                        ),
                      ),
                    ),
                  );
                }

                if (state is DashboardError) {
                  return SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 30,
                        horizontal: 20,
                      ),
                      child: Center(
                        child: Text(
                          state.message,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.redAccent,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  );
                }

                if (state is DashboardLoaded) {
                  final listBarang = state.barangTerbaru;

                  if (listBarang.isEmpty) {
                    return const SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 40),
                        child: Center(
                          child: Text(
                            'Belum ada penemuan barang terbaru.',
                            style: TextStyle(color: Colors.grey, fontSize: 13),
                          ),
                        ),
                      ),
                    );
                  }

                  return SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    sliver: SliverList.builder(
                      itemCount: listBarang.length,
                      itemBuilder: (context, index) {
                        final item = listBarang[index];

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: SharedWidgets.barangTemuanCard(
                            title: item.title,
                            category: item.category,
                            location: item.location,
                            time: item.time,
                            imageUrl: item.imageUrl,
                            heroTag: 'home_barang_${item.id}_$index',
                            onTap: () {
                              Navigator.of(
                                context,
                                rootNavigator: true,
                              ).pushNamed(
                                AppRoutes.detailBarang,
                                arguments: item,
                              );
                            },
                          ),
                        );
                      },
                    ),
                  );
                }

                return const SliverToBoxAdapter(child: SizedBox.shrink());
              },
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }
}
