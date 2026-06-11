import 'package:flutter/material.dart';

class DetailRiwayatKlaimPage extends StatelessWidget {
  final Map<String, dynamic> item;

  const DetailRiwayatKlaimPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    // Memastikan teks status dalam huruf kecil (lowercase) agar pengecekan logic aman
    final String currentStatus = (item['status'] ?? 'diproses').toLowerCase();

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // Elegant Header Section
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: MediaQuery.of(context).padding.top + 16,
                bottom: 20,
              ),
              child: Row(
                children: [
                  _buildRoundButton(
                    context,
                    icon: Icons
                        .chevron_left_rounded, // Tombol back bulat abu-abu sesuai gambar
                    onTap: () {
                      if (Navigator.canPop(context)) {
                        Navigator.pop(context);
                      }
                    },
                  ),
                  const SizedBox(width: 16),
                  const Text(
                    'Detail Pengajuan',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Main Content Section
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Foto Barang dengan Soft Shadow
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Image.network(
                      item['image'] ??
                          'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?q=80&w=600',
                      width: double.infinity,
                      height: 220,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // Nama Barang & ID Klaim
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['title'] ?? 'Nama Barang',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1E3A8A), // Biru Utama KAI
                        letterSpacing: -0.8,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'ID Klaim: ${item['id'] ?? '-'}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF94A3B8),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),
                const Divider(color: Color(0xFFF1F5F9), thickness: 2),
                const SizedBox(height: 24),

                // Info Grid (Kategori, Rute, Lokasi Temuan, Waktu Klaim)
                _buildModernInfoGrid(),

                const SizedBox(height: 28),

                // Deskripsi Barang Box
                const Text(
                  'DESKRIPSI BARANG',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.5,
                    color: Color(0xFF94A3B8),
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFF1F5F9)),
                  ),
                  child: Text(
                    item['description'] ??
                        'Tidak ada deskripsi tambahan untuk barang ini.',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF475569),
                      height: 1.6,
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                // MODERN MINIMALIST STATUS TRACKER
                const Text(
                  'TRACKING STATUS',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.5,
                    color: Color(0xFF94A3B8),
                  ),
                ),
                const SizedBox(height: 12),

                _buildModernStatusCard(currentStatus),

                const SizedBox(height: 40),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  // --- MODERN COMPONENT: STATUS CARD TRACKER ---
  Widget _buildModernStatusCard(String status) {
    bool isRejected = status == 'ditolak';
    bool isAccepted = status == 'diterima';

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isRejected ? const Color(0xFFFFF1F2) : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: isRejected ? const Color(0xFFFFE4E6) : const Color(0xFFF1F5F9),
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          if (isRejected) ...[
            _buildMinimalStep(
              'Klaim Diajukan',
              true,
              true,
              false,
              isRejectedState: false,
            ),
            _buildMinimalStep(
              'Klaim Ditolak',
              true,
              false,
              true,
              isRejectedState: true, // Mengaktifkan indikator silang (X) merah
              desc:
                  'Mohon maaf, bukti kepemilikan yang Anda lampirkan tidak sesuai atau kurang kuat.',
            ),
          ] else ...[
            _buildMinimalStep('Klaim Diajukan', true, true, false),
            _buildMinimalStep(
              'Verifikasi Petugas',
              true,
              isAccepted,
              false,
              desc: status == 'diproses'
                  ? 'Petugas sedang mencocokkan data & bukti kepemilikan Anda.'
                  : null,
            ),
            _buildMinimalStep(
              'Barang Siap Diambil',
              isAccepted,
              isAccepted,
              true,
              desc: isAccepted
                  ? 'Verifikasi sukses! Silakan ambil barang di stasiun tujuan dengan membawa kartu identitas.'
                  : null,
            ),
          ],
        ],
      ),
    );
  }

  // --- MODERN COMPONENT: MINIMAL STEP ROW ---
  Widget _buildMinimalStep(
    String title,
    bool isActive,
    bool isCompleted,
    bool isLast, {
    String? desc,
    bool isRejectedState = false,
  }) {
    Color indicatorColor = Colors.white;
    if (isRejectedState) {
      indicatorColor = const Color(0xFFEF4444);
    } else if (isCompleted) {
      indicatorColor = const Color(0xFF10B981);
    } else if (isActive) {
      indicatorColor = const Color(0xFFD97706);
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: indicatorColor,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isRejectedState
                        ? const Color(0xFFFEE2E2)
                        : (isCompleted
                              ? Colors.transparent
                              : (isActive
                                    ? const Color(0xFFFEF3C7)
                                    : const Color(0xFFE2E8F0))),
                    width: isActive ? 4 : 2,
                  ),
                  boxShadow: isActive
                      ? [
                          BoxShadow(
                            color: indicatorColor.withOpacity(0.25),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ]
                      : null,
                ),
                child: isRejectedState
                    ? const Icon(
                        Icons.close_rounded,
                        size: 12,
                        color: Colors.white,
                      )
                    : (isCompleted
                          ? const Icon(
                              Icons.check,
                              size: 12,
                              color: Colors.white,
                            )
                          : (isActive
                                ? Center(
                                    child: Container(
                                      width: 6,
                                      height: 6,
                                      decoration: const BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  )
                                : null)),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: isCompleted
                          ? const Color(0xFF10B981)
                          : const Color(0xFFE2E8F0),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: isRejectedState
                        ? const Color(0xFF991B1B)
                        : (isActive
                              ? const Color(0xFF1E293B)
                              : const Color(0xFF94A3B8)),
                  ),
                ),
                if (desc != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 4, bottom: 18),
                    child: Text(
                      desc,
                      style: TextStyle(
                        fontSize: 12,
                        color: isRejectedState
                            ? const Color(0xFFB91C1C)
                            : const Color(0xFF64748B),
                        height: 1.4,
                      ),
                    ),
                  )
                else
                  const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- HELPER: MODERN INFO GRID ---
  Widget _buildModernInfoGrid() {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildGridTile(
              'KATEGORI',
              item['category'] ?? 'Aksesoris',
              Icons.category_outlined,
            ),
            _buildGridTile(
              'RUTE',
              item['rute'] ?? 'Gambir - Bandung',
              Icons.train_outlined,
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildGridTile(
              'LOKASI TEMUAN',
              // Ditambahkan default teks stasiun yang panjang jika item['location'] kosong/hanya kata "Stasiun"
              (item['location'] == null || item['location'] == 'Stasiun')
                  ? 'Stasiun Jurangmangu'
                  : item['location'],
              Icons.location_on_outlined,
            ),
            _buildGridTile(
              'WAKTU KLAIM',
              item['date'] ?? '-',
              Icons.access_time,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGridTile(String label, String value, IconData icon) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment
            .start, // Mengubah ke start agar teks panjang sejajar atas dengan icon
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 18, color: const Color(0xFF475569)),
          ),
          const SizedBox(width: 12),
          // Menggunakan Flexible agar susunan layout text aman jika teks membungkus ke bawah (wrap)
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF94A3B8),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E293B),
                    height: 1.3,
                  ),
                  maxLines:
                      2, // Maksimal 2 baris agar muat nama stasiun panjang
                  overflow: TextOverflow
                      .ellipsis, // Jika lebih dari 2 baris baru diberi titik-titik (...)
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- HELPER: TOMBOL BACK BULAT ABU-ABU MODERN ---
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
          color: Color(
            0xFFF1F5F9,
          ), // Warna background abu-abu halus sesuai mockup gambar
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(
              right: 2.0,
            ), // Kalibrasi posisi optik ikon chevron-left agar pas di tengah
            child: Icon(icon, size: 24, color: const Color(0xFF475569)),
          ),
        ),
      ),
    );
  }
}
