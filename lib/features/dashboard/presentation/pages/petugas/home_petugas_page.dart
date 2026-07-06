import 'package:jejakkai/global_libraries.dart';
import 'package:jejakkai/routes.dart';

class HomePetugasPage extends StatefulWidget {
  const HomePetugasPage({super.key});

  @override
  State<HomePetugasPage> createState() => _HomePetugasPageState();
}

class _HomePetugasPageState extends State<HomePetugasPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    // 🎬 Mengatur animasi masuk komponen dashboard
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0.0, 0.1), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeOutCubic,
          ),
        );

    // Memicu pengambilan data terbaru ke masing-masing BLoc
    context.read<BarangBloc>().add(LoadAllBarangEvent());
    context.read<ClaimBloc>().add(FetchAllKlaimMasukEvent());

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F7FA),
      body: BlocBuilder<BarangBloc, BarangState>(
        builder: (context, barangState) {
          return BlocBuilder<ClaimBloc, ClaimState>(
            builder: (context, claimState) {
              int jumlahBarang = 0;
              int jumlahKlaimPending = 0;

              if (barangState is BarangLoadedState) {
                jumlahBarang = barangState.filteredBarang.length;
              }

              if (claimState is AllKlaimMasukLoaded) {
                jumlahKlaimPending = claimState.klaimList.where((k) {
                  final statusKlaim = (k.status ?? '').toString().trim();
                  return statusKlaim.contains('Menunggu Konfirmasi') ||
                      statusKlaim.contains('Diproses') ||
                      statusKlaim.contains('Disetujui') ||
                      statusKlaim.contains('Ditolak');
                }).length;
              }

              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.only(
                        left: 24,
                        right: 24,
                        top: MediaQuery.of(context).padding.top + 24,
                        bottom: 48,
                      ),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF0F284D), Color(0xFF1E4C8A)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(32),
                          bottomRight: Radius.circular(32),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Welcome Back!',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Petugas KAI',
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: -0.5,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'Mode Manajemen Logistik',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    FadeTransition(
                      opacity: _fadeAnimation,
                      child: SlideTransition(
                        position: _slideAnimation,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // ✨ STATS CARD FLOATING HORIZONTAL
                              Transform.translate(
                                offset: const Offset(0, -28),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 18,
                                    horizontal: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFF3B82F6),
                                        Color(0xFF1D4ED8),
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    borderRadius: BorderRadius.circular(24),
                                    boxShadow: [
                                      BoxShadow(
                                        color: const Color(
                                          0xFF1D4ED8,
                                        ).withOpacity(0.3),
                                        blurRadius: 20,
                                        offset: const Offset(0, 10),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    children: [
                                      _buildHeaderStatItem(
                                        label: 'Total Barang',
                                        value: '$jumlahBarang',
                                        icon: Icons.inventory_2_outlined,
                                      ),
                                      Container(
                                        height: 35,
                                        width: 1,
                                        color: Colors.white.withOpacity(0.2),
                                      ),
                                      _buildHeaderStatItem(
                                        label: 'Klaim Masuk',
                                        value: '$jumlahKlaimPending',
                                        icon: Icons.assignment_late_outlined,
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              if (claimState is ClaimError)
                                Container(
                                  margin: const EdgeInsets.only(bottom: 16),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.red.shade50,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Colors.red.shade200,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.error_outline,
                                        color: Colors.red.shade700,
                                        size: 20,
                                      ),
                                      const SizedBox(width: 10),
                                      const Expanded(
                                        child: Text(
                                          'Koneksi data klaim bermasalah / constraint DB error.',
                                          style: TextStyle(
                                            color: Colors.red,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                              const SizedBox(height: 4),

                              // 🚀 SEKSI AKSI CEPAT PETUGAS
                              const Text(
                                'Aksi Cepat Petugas',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF0F284D),
                                  letterSpacing: -0.3,
                                ),
                              ),
                              const SizedBox(height: 14),

                              _buildActionCard(
                                title: 'Input Barang Temuan Baru',
                                subtitle:
                                    'Catat barang bawaan penumpang tertinggal',
                                gradientColors: [
                                  const Color(0xFFFF6B35),
                                  const Color(0xFFEA580C),
                                ],
                                icon: Icons.add_box_rounded,
                                shadowColor: const Color(
                                  0xFFEA580C,
                                ).withOpacity(0.25),
                                onTap: () {
                                  print(
                                    "Membuka form input barang lewat root navigator...",
                                  );
                                  Navigator.of(
                                    context,
                                    rootNavigator: true,
                                  ).pushNamed(AppRoutes.tambahBarangPetugas);
                                },
                              ),

                              const SizedBox(height: 16),

                              // 🔵 CARD AKSI KEDUA: Kelola & Cek Daftar Klaim
                              _buildActionCard(
                                title: 'Kelola Seluruh Barang & Klaim',
                                subtitle:
                                    'Verifikasi klaim masuk & status barang temuan',
                                gradientColors: [
                                  const Color(0xFF475569),
                                  const Color(0xFF1E293B),
                                ],
                                icon: Icons.fact_check_rounded,
                                shadowColor: const Color(
                                  0xFF1E293B,
                                ).withOpacity(0.2),
                                onTap: () {
                                  MainLayoutPetugas.pindahKeTabKelolaBarang(
                                    context,
                                  );
                                },
                              ),

                              const SizedBox(height: 32),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildHeaderStatItem({
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: Colors.white70, size: 20),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: Colors.white.withOpacity(0.8),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard({
    required String title,
    required String subtitle,
    required List<Color> gradientColors,
    required IconData icon,
    required Color shadowColor,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: shadowColor,
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(icon, color: Colors.white, size: 28),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: Colors.white.withOpacity(0.7),
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
