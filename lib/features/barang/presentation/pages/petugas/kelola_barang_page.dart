import 'package:jejakkai/global_libraries.dart';
import 'package:jejakkai/routes.dart';

class KelolaBarangPage extends StatefulWidget {
  const KelolaBarangPage({super.key});

  @override
  State<KelolaBarangPage> createState() => _KelolaBarangPageState();
}

class _KelolaBarangPageState extends State<KelolaBarangPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _panggilDataAwal();
  }

  void _panggilDataAwal() {
    context.read<BarangBloc>().add(LoadAllBarangEvent());
    context.read<ClaimBloc>().add(FetchAllKlaimMasukEvent());
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _tampilkanDialogAksiKlaim(BuildContext context, ClaimEntity klaim) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        final currentStatus = klaim.status.toLowerCase();
        Color badgeBgColor = const Color(0xFFFEF3C7);
        Color badgeTextColor = const Color(0xFFD97706);

        if (currentStatus == 'disetujui') {
          badgeBgColor = const Color(0xFFD1FADF);
          badgeTextColor = const Color(0xFF027A48);
        } else if (currentStatus == 'ditolak') {
          badgeBgColor = const Color(0xFFFEE4E2);
          badgeTextColor = const Color(0xFFD92D20);
        }

        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          backgroundColor: Colors.white,
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 40,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // HEADER DIALOG
                Padding(
                  padding: const EdgeInsets.only(
                    left: 24,
                    right: 14,
                    top: 20,
                    bottom: 10,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            SolarIconsOutline.shieldCheck,
                            color: Color(0xFF1E6AFB),
                            size: 22,
                          ),
                          SizedBox(width: 8),
                          Text(
                            "Verifikasi Klaim",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1E293B),
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(
                          SolarIconsOutline.closeSquare,
                          color: Color(0xFF94A3B8),
                          size: 24,
                        ),
                        onPressed: () => Navigator.pop(dialogContext),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1, color: Color(0xFFF1F5F9)),

                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // FOTO BUKTI DARI PENUMPANG
                      const Text(
                        "BUKTI PENUMPANG",
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF64748B),
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        height: 180,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child:
                            klaim.buktiFotoUrl != null &&
                                klaim.buktiFotoUrl!.isNotEmpty
                            ? Image.network(
                                klaim.buktiFotoUrl!,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(
                                      SolarIconsOutline.galleryCircle,
                                      size: 44,
                                      color: Color(0xFF94A3B8),
                                    ),
                              )
                            : const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    SolarIconsOutline.galleryCircle,
                                    size: 40,
                                    color: Color(0xFF94A3B8),
                                  ),
                                  SizedBox(height: 6),
                                  Text(
                                    "Tidak ada foto bukti",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF94A3B8),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                      const SizedBox(height: 20),

                      _buildInfoRow(
                        SolarIconsOutline.boxMinimalistic,
                        "Nama Barang",
                        klaim.barang?.title ?? "Tidak diketahui",
                      ),
                      _buildInfoRow(
                        SolarIconsOutline.hashtagSquare,
                        "Nomor Klaim",
                        klaim.nomorKlaim.isNotEmpty ? klaim.nomorKlaim : "-",
                        isBoldValue: true,
                        valueColor: const Color(0xFF1E6AFB),
                      ),
                      _buildInfoRow(
                        SolarIconsOutline.phoneCalling,
                        "No. WhatsApp / HP",
                        klaim.noHpKlaim.isNotEmpty ? klaim.noHpKlaim : "-",
                      ),

                      const SizedBox(height: 4),

                      // BADGE STATUS
                      Row(
                        children: [
                          const Icon(
                            SolarIconsOutline.infoCircle,
                            size: 16,
                            color: Color(0xFF64748B),
                          ),
                          const SizedBox(width: 6),
                          const Text(
                            "Status Saat Ini:",
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFF64748B),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: badgeBgColor,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Text(
                              klaim.status.toUpperCase(),
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: badgeTextColor,
                                letterSpacing: 0.3,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 32),

                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFFEE4E2),
                                foregroundColor: const Color(0xFFD92D20),
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              icon: const Icon(
                                SolarIconsOutline.closeCircle,
                                size: 18,
                              ),
                              onPressed: () {
                                context.read<ClaimBloc>().add(
                                  UpdateStatusKlaimEvent(
                                    claimId: klaim.id,
                                    status: 'Ditolak',
                                  ),
                                );
                                Navigator.pop(dialogContext);
                              },
                              label: const Text(
                                "Tolak Klaim",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF027A48),
                                foregroundColor: Colors.white,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              icon: const Icon(
                                SolarIconsOutline.checkCircle,
                                size: 18,
                              ),
                              onPressed: () {
                                context.read<ClaimBloc>().add(
                                  UpdateStatusKlaimEvent(
                                    claimId: klaim.id,
                                    status: 'Disetujui',
                                  ),
                                );
                                Navigator.pop(dialogContext);
                              },
                              label: const Text(
                                "Setujui Klaim",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _tampilkanDialogHapusBarang(
    BuildContext context,
    String barangId,
    String title,
  ) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(
              SolarIconsOutline.trashBinMinimalistic,
              color: Colors.redAccent,
              size: 24,
            ),
            SizedBox(width: 8),
            Text(
              'Hapus Barang Temuan?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Text(
          'Apakah Anda yakin ingin menghapus "$title" dari sistem? Data yang dihapus tidak bisa dikembalikan.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text(
              'Batal',
              style: TextStyle(
                color: AppColors.textGray,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              context.read<BarangBloc>().add(HapusBarangTemuanEvent(barangId));
              Navigator.pop(dialogContext);
            },
            child: const Text(
              'Hapus',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          'Kelola Temuan & Klaim',
          style: TextStyle(
            color: Color(0xFF1E3A8A),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(16),
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 8),
            child: Container(
              height: 42,
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TabBar(
                controller: _tabController,
                labelColor: Colors.white,
                unselectedLabelColor: const Color(0xFF64748B),
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1E6AFB), Color(0xFF2563EB)],
                  ),
                ),
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
                tabs: const [
                  Tab(text: 'Daftar Barang'),
                  Tab(text: 'Klaim Masuk'),
                ],
              ),
            ),
          ),
        ),
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<BarangBloc, BarangState>(
            listener: (context, state) {
              if (state is AksiPetugasSuccessState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: const Color(0xFF027A48),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
                _panggilDataAwal();
              } else if (state is BarangErrorState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: Colors.red,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            },
          ),
          BlocListener<ClaimBloc, ClaimState>(
            listener: (context, state) {
              if (state is SubmitClaimSuccess ||
                  state is UpdateStatusKlaimSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Aksi klaim berhasil diproses!"),
                    backgroundColor: Color(0xFF027A48),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
                _panggilDataAwal();
              } else if (state is ClaimError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: Colors.red,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            },
          ),
        ],
        child: TabBarView(
          controller: _tabController,
          children: [
            // TAB 1: DAFTAR BARANG
            BlocBuilder<BarangBloc, BarangState>(
              builder: (context, state) {
                if (state is BarangLoadingState)
                  return SharedWidgets.loadingIndicator();

                if (state is BarangLoadedState) {
                  final listBarang = state.filteredBarang;
                  final selectedCategory =
                      (state as dynamic).selectedCategory ?? 'Semua';
                  final listKategoriBaku = [
                    'Semua',
                    'Elektronik',
                    'Dokumen',
                    'Pakaian',
                    'Tas & Dompet',
                    'Lainnya',
                  ];

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(
                          left: 20.0,
                          top: 16.0,
                          bottom: 8.0,
                        ),
                        child: Text(
                          'Kategori Barang',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                      ),
                      Container(
                        height: 46,
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          scrollDirection: Axis.horizontal,
                          itemCount: listKategoriBaku.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 8),
                          itemBuilder: (context, idx) {
                            final kategori = listKategoriBaku[idx];
                            final isSelected =
                                kategori.toLowerCase() ==
                                selectedCategory.toString().toLowerCase();

                            return SharedWidgets.categoryItem(
                              label: kategori,
                              isSelected: isSelected,
                              isActiveGray: true,
                              onTap: () => context.read<BarangBloc>().add(
                                ChangeCategoryEvent(kategori),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                      Expanded(
                        child: listBarang.isEmpty
                            ? const Center(
                                child: Text(
                                  'Belum ada data barang temuan.',
                                  style: TextStyle(color: AppColors.textGray),
                                ),
                              ).animate().fadeIn()
                            : RefreshIndicator(
                                onRefresh: () async => _panggilDataAwal(),
                                color: const Color(0xFF1E6AFB),
                                child: ListView.separated(
                                  padding: const EdgeInsets.only(
                                    left: 20,
                                    right: 20,
                                    top: 10,
                                    bottom: 120,
                                  ),
                                  itemCount: listBarang.length,
                                  separatorBuilder: (_, __) =>
                                      const SizedBox(height: 12),
                                  itemBuilder: (context, index) {
                                    final barang = listBarang[index];
                                    String formattedDate =
                                        barang.time.contains(' ')
                                        ? barang.time.split(' ')[0]
                                        : barang.time;

                                    return Stack(
                                          children: [
                                            SharedWidgets.barangTemuanCard(
                                              title: barang.title,
                                              category: barang.category,
                                              location: barang.location,
                                              time: formattedDate,
                                              imageUrl: barang.imageUrl,
                                              heroTag: 'barang_${barang.id}',
                                              onTap: () {
                                                Navigator.of(
                                                  context,
                                                  rootNavigator: true,
                                                ).pushNamed(
                                                  AppRoutes.detailBarang,
                                                  arguments: barang,
                                                );
                                              },
                                            ),
                                            Positioned(
                                              top: 12,
                                              right: 12,
                                              child: Row(
                                                children: [
                                                  _buildCircleActionButton(
                                                    icon: SolarIconsOutline.pen,
                                                    color: const Color(
                                                      0xFF1E6AFB,
                                                    ),
                                                    onTap: () {
                                                      Navigator.of(
                                                        context,
                                                        rootNavigator: true,
                                                      ).pushNamed(
                                                        AppRoutes
                                                            .tambahBarangPetugas,
                                                        arguments: barang,
                                                      );
                                                    },
                                                  ),
                                                  const SizedBox(width: 8),
                                                  _buildCircleActionButton(
                                                    icon: SolarIconsOutline
                                                        .trashBinMinimalistic,
                                                    color: Colors.redAccent,
                                                    onTap: () =>
                                                        _tampilkanDialogHapusBarang(
                                                          context,
                                                          barang.id,
                                                          barang.title,
                                                        ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        )
                                        .animate()
                                        .fadeIn(duration: 300.ms)
                                        .slideY(begin: 0.1);
                                  },
                                ),
                              ),
                      ),
                    ],
                  );
                }
                return _buildErrorState(context);
              },
            ),

            // TAB 2: KLAIM MASUK
            BlocBuilder<ClaimBloc, ClaimState>(
              builder: (context, state) {
                if (state is ClaimLoading)
                  return SharedWidgets.loadingIndicator();

                if (state is AllKlaimMasukLoaded) {
                  final listKlaim = state.klaimList;

                  if (listKlaim.isEmpty) {
                    return const Center(
                      child: Text(
                        'Tidak ada permohonan klaim masuk.',
                        style: TextStyle(color: AppColors.textGray),
                      ),
                    ).animate().fadeIn();
                  }

                  return RefreshIndicator(
                    onRefresh: () async => _panggilDataAwal(),
                    color: const Color(0xFF1E6AFB),
                    child: ListView.separated(
                      padding: const EdgeInsets.only(
                        left: 20,
                        right: 20,
                        top: 16,
                        bottom: 120,
                      ),
                      itemCount: listKlaim.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final klaim = listKlaim[index];
                        final currentStatus = klaim.status.toLowerCase();

                        String formattedClaimDate =
                            klaim.createdAt.contains(' ')
                            ? klaim.createdAt.split(' ')[0]
                            : klaim.createdAt;

                        return InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () {
                            if ([
                              'diproses',
                              'pending',
                              'menunggu konfirmasi',
                            ].contains(currentStatus)) {
                              _tampilkanDialogAksiKlaim(context, klaim);
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Permintaan klaim ini sudah selesai diverifikasi.',
                                  ),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            }
                          },
                          child: SharedWidgets.claimHistoryCard(
                            title: klaim.barang?.title ?? 'Barang Temuan',
                            idClaim: klaim.nomorKlaim.isNotEmpty
                                ? klaim.nomorKlaim
                                : klaim.id.substring(0, 8).toUpperCase(),
                            date: formattedClaimDate,
                            statusLabel: klaim.status,
                            imageUrl: klaim.barang?.imageUrl ?? '',
                            onDelete: () {},
                          ),
                        ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.1);
                      },
                    ),
                  );
                }

                return Center(
                  child: TextButton.icon(
                    onPressed: () => context.read<ClaimBloc>().add(
                      FetchAllKlaimMasukEvent(),
                    ),
                    icon: const Icon(
                      SolarIconsOutline.refresh,
                      color: Color(0xFF1E6AFB),
                    ),
                    label: const Text(
                      'Muat Ulang Klaim',
                      style: TextStyle(
                        color: Color(0xFF1E6AFB),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 95.0, right: 4.0),
        child: FloatingActionButton.extended(
          backgroundColor: const Color(0xFF1E3A8A),
          elevation: 4,
          icon: const Icon(
            SolarIconsOutline.documentAdd,
            color: Colors.white,
            size: 20,
          ), // Icon FAB Terbaru
          label: const Text(
            "Tambah",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.2,
            ),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          onPressed: () {
            Navigator.of(
              context,
              rootNavigator: true,
            ).pushNamed(AppRoutes.tambahBarangPetugas);
          },
        ),
      ),
    );
  }

  Widget _buildCircleActionButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(icon, size: 15, color: color),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    IconData icon,
    String label,
    String value, {
    bool isBoldValue = false,
    Color? valueColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 16, color: const Color(0xFF64748B)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF94A3B8),
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: isBoldValue ? FontWeight.bold : FontWeight.w600,
                    color: valueColor ?? const Color(0xFF1E293B),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Color(0xFFFEE4E2),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                SolarIconsOutline.cloudMinus,
                size: 44,
                color: Colors.red,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Gagal Mengambil Data Barang',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Koneksi internet terganggu atau server Supabase sedang sibuk.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: AppColors.textGray),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () =>
                  context.read<BarangBloc>().add(LoadAllBarangEvent()),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E6AFB),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                elevation: 0,
              ),
              icon: const Icon(SolarIconsOutline.refresh, size: 18),
              label: const Text(
                'Coba Muat Ulang',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn();
  }
}
