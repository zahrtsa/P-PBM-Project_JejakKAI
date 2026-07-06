import 'package:flutter/material.dart';
import 'package:jejakkai/global_libraries.dart';

class DetailRiwayatKlaimPage extends StatelessWidget {
  final Map<String, dynamic> item;

  const DetailRiwayatKlaimPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final String statusRaw = (item['status_klaim'] ?? 'Menunggu Konfirmasi')
        .toString()
        .toLowerCase();

    final itemDetail = item['found_items'] as Map<String, dynamic>? ?? {};

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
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
                    icon: Icons.chevron_left_rounded,
                    onTap: () {
                      if (Navigator.canPop(context)) Navigator.pop(context);
                    },
                  ),
                  const SizedBox(width: 16),
                  const Text(
                    'Detail Pengajuan',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // STATUS TRACKING TIMELINE STEPS
                _buildTrackingTimeline(statusRaw),
                const SizedBox(height: 24),
                const Divider(color: Color(0xFFF1F5F9), thickness: 1.5),
                const SizedBox(height: 16),

                const Text(
                  'Informasi Pengajuan',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 16),
                _buildDetailRow(
                  SolarIconsOutline.hashtag,
                  'ID / Nomor Klaim',
                  item['nomor_klaim'] ?? item['id'] ?? '-',
                ),
                const SizedBox(height: 12),
                _buildDetailRow(
                  SolarIconsOutline.box,
                  'Nama Barang',
                  itemDetail['nama_barang'] ??
                      item['nama_barang'] ??
                      'Barang Temuan',
                ),
                const SizedBox(height: 12),
                _buildDetailRow(
                  SolarIconsOutline.calendar,
                  'Tanggal Pengajuan',
                  item['created_at']?.toString().split('T').first ?? '-',
                ),
                const SizedBox(height: 12),
                _buildDetailRow(
                  SolarIconsOutline.mapPoint,
                  'Lokasi Temuan / Penyimpanan',
                  itemDetail['lokasi_temuan'] ??
                      itemDetail['storage'] ??
                      'Stasiun Pengelola',
                ),
                const SizedBox(height: 12),
                _buildDetailRow(
                  SolarIconsOutline.userId,
                  'NIK Pengaju',
                  item['nik_klaim'] ?? '-',
                ),
                const SizedBox(height: 12),
                _buildDetailRow(
                  SolarIconsOutline.phone,
                  'No. HP Terdaftar',
                  item['no_hp_klaim'] ?? '-',
                ),
                const SizedBox(height: 32),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrackingTimeline(String status) {
    bool isMenunggu = status == 'menunggu konfirmasi';
    bool isDisetujui = status == 'disetujui' || status == 'diterima';
    bool isDitolak = status == 'ditolak';

    return Column(
      children: [
        _buildTimelineStep(
          'Pengajuan Dikirim',
          'Petugas sedang memverifikasi dokumen kepemilikan Anda.',
          true,
          true,
        ),
        _buildTimelineStep(
          isDitolak ? 'Pengajuan Ditolak' : 'Klaim Selesai & Disetujui',
          isDitolak
              ? 'Maaf, bukti kepemilikan kurang kuat.'
              : (isMenunggu
                    ? 'Menunggu persetujuan atau validasi dari petugas.'
                    : 'Silakan ambil barang di stasiun penyimpanan terkait.'),
          isDisetujui || isDitolak,
          false,
          isErrorColor: isDitolak,
        ),
      ],
    );
  }

  Widget _buildTimelineStep(
    String title,
    String desc,
    bool isActive,
    bool hasLine, {
    bool isErrorColor = false,
  }) {
    Color stepColor = isActive
        ? (isErrorColor ? Colors.red : AppColors.primaryBlue)
        : const Color(0xFFE2E8F0);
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
            if (hasLine)
              Container(width: 2, height: 45, color: const Color(0xFFE2E8F0)),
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
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primaryBlue, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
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
          child: Padding(
            padding: const EdgeInsets.only(right: 2.0),
            child: Icon(icon, size: 22, color: const Color(0xFF475569)),
          ),
        ),
      ),
    );
  }
}
