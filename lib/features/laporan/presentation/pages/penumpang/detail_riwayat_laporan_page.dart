import 'package:jejakkai/global_libraries.dart'; // Sesuaikan jika AppColors ada di sini

class DetailRiwayatLaporanPage extends StatelessWidget {
  final LaporanEntity laporan;

  const DetailRiwayatLaporanPage({super.key, required this.laporan});

  @override
  Widget build(BuildContext context) {
    final String statusRaw = laporan.status.toLowerCase().trim();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // AppBar Custom
          SliverToBoxAdapter(
            child: Container(
              color: Colors.white,
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: MediaQuery.of(context).padding.top + 16,
                bottom: 20,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      _buildRoundButton(
                        context,
                        icon: Icons.chevron_left_rounded,
                        onTap: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 16),
                      const Text(
                        'Detail Laporan Kehilangan',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ],
                  ),
                  if (statusRaw != 'selesai' &&
                      statusRaw != 'ditolak' &&
                      statusRaw != 'ditemukan')
                    _buildRoundButton(
                      context,
                      icon: SolarIconsOutline.pen,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                AddLaporanPage(laporanLama: laporan),
                          ),
                        ).then((_) {
                          if (context.mounted) {
                            context.read<LaporanBloc>().add(
                              LoadRiwayatLaporanEvent(),
                            );
                          }
                        });
                      },
                    ),
                ],
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: _buildTrackingTimeline(statusRaw),
                ),
                const SizedBox(height: 24),

                const Text(
                  'Foto Barang Laporan',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    image: DecorationImage(
                      image: NetworkImage(
                        laporan.imageUrl ?? 'https://placehold.co/400x200',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                const Text(
                  'Informasi Laporan Kehilangan',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildDetailRow(
                        SolarIconsOutline.hashtag,
                        'Nomor Laporan',
                        laporan.nomorLaporan,
                      ),
                      _buildDivider(),
                      _buildDetailRow(
                        SolarIconsOutline.box,
                        'Nama Barang',
                        laporan.title,
                      ),
                      _buildDivider(),
                      _buildDetailRow(
                        SolarIconsOutline.notes,
                        'Kategori',
                        laporan.category,
                      ),
                      _buildDivider(),
                      _buildDetailRow(
                        SolarIconsOutline.mapPoint,
                        'Lokasi Utama',
                        'Di ${laporan.locationType}',
                      ),
                      _buildDivider(),
                      if (laporan.locationType.toLowerCase() == 'kereta') ...[
                        _buildDetailRow(
                          SolarIconsOutline.streetsNavigation,
                          'Rute Perjalanan',
                          '${laporan.routeFrom} ➔ ${laporan.routeTo}',
                        ),
                      ] else ...[
                        _buildDetailRow(
                          SolarIconsOutline.home,
                          'Stasiun Kejadian',
                          laporan.station ?? '-',
                        ),
                      ],
                      _buildDivider(),
                      _buildDetailRow(
                        SolarIconsOutline.compass,
                        'Area Spesifik',
                        laporan.specificArea,
                      ),
                      _buildDivider(),
                      _buildDetailRow(
                        SolarIconsOutline.letter,
                        'Deskripsi Fisik Tambahan',
                        laporan.description,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 120),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Divider(color: Color(0xFFF1F5F9), height: 1),
    );
  }

  Widget _buildTrackingTimeline(String status) {
    bool isDiproses = status == 'diproses';
    bool isDitemukan = status == 'ditemukan';
    bool isSelesai = status == 'selesai';

    return Column(
      children: [
        _buildTimelineStep(
          'Laporan Dibuat',
          'Laporan berhasil dikirim dan menunggu verifikasi awal petugas.',
          true,
          true,
          isDiproses || isDitemukan || isSelesai,
        ),
        _buildTimelineStep(
          'Sedang Diproses Pencarian',
          isDitemukan || isSelesai
              ? 'Pencarian selesai. Petugas telah memperbarui hasil penanganan.'
              : 'Petugas stasiun dan koordinator gerbong sedang melakukan penyisiran lokasi.',
          isDiproses || isDitemukan || isSelesai,
          true,
          isDitemukan || isSelesai,
        ),
        _buildTimelineStep(
          isDitemukan ? 'Barang Ditemukan!' : 'Laporan Selesai',
          isSelesai
              ? 'Barang telah diserahkan kembali kepada pemilik atau status ditutup resmi.'
              : isDitemukan
              ? 'Kabar baik! Barang Anda telah ditemukan oleh petugas. Silakan hubungi pusat informasi stasiun terkait.'
              : 'Menunggu konfirmasi penemuan oleh tim internal KAI.',
          isDitemukan || isSelesai,
          false,
          false,
        ),
      ],
    );
  }

  Widget _buildTimelineStep(
    String title,
    String desc,
    bool isActive,
    bool hasLine,
    bool isLineActive,
  ) {
    Color primaryColor = const Color(0xFF1E3A8A);
    Color stepColor = isActive ? primaryColor : const Color(0xFFE2E8F0);
    Color lineColor = isLineActive ? primaryColor : const Color(0xFFE2E8F0);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: stepColor,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
            if (hasLine) Container(width: 2, height: 50, color: lineColor),
          ],
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isActive ? Colors.black : const Color(0xFF94A3B8),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                desc,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF64748B),
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFEFF6FF),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: const Color(0xFF2563EB), size: 18),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF94A3B8),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1E293B),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoundButton(
    BuildContext context, {
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50),
      child: Container(
        width: 40,
        height: 40,
        decoration: const BoxDecoration(
          color: Color(0xFFF1F5F9),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Icon(icon, size: 20, color: const Color(0xFF475569)),
        ),
      ),
    );
  }
}
