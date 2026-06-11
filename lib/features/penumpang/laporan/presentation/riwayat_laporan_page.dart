import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart'; // Menggunakan Solar Icons
import '../../../../core/utils/shared_widgets.dart'; // Sesuaikan path ini dengan project kamu
import 'add_laporan_page.dart'; // <<< PASTIKAN IMPORT HALAMAN YANG BARU DI SINI

class RiwayatLaporanPage extends StatefulWidget {
  const RiwayatLaporanPage({super.key});

  @override
  State<RiwayatLaporanPage> createState() => _RiwayatLaporanPageState();
}

class _RiwayatLaporanPageState extends State<RiwayatLaporanPage> {
  String selectedFilter = 'Semua';
  final List<String> filters = [
    'Semua',
    'Elektronik',
    'Dokumen',
    'Tas & Pakaian',
  ];

  // 1. DATA DUMMY DENGAN CODE UNIK ID YANG BERBEDA
  List<Map<String, dynamic>> laporanData = [
    {
      'title': 'Tas Bekal',
      'id': 'KAI-LPR-260503-001',
      'date': '15 Mei 2026, 08:30',
      'status': 'Diproses',
      'statusColor': const Color(0xFFFFF7ED),
      'statusTextColor': const Color(0xFFEA580C),
      'category': 'Tas & Pakaian',
      'image':
          'https://images.unsplash.com/photo-1544816155-12df9643f363?q=80&w=200',
    },
    {
      'title': 'Lanyard dan Kartu',
      'id': 'KAI-LPR-260503-002', // ID Unik Berbeda
      'date': '16 Mei 2026, 10:15',
      'status': 'Diterima',
      'statusColor': const Color(0xFFF0FDF4),
      'statusTextColor': const Color(0xFF16A34A),
      'category': 'Dokumen',
      'image':
          'https://images.unsplash.com/photo-1623479322729-28b25c16b011?q=80&w=200',
    },
    {
      'title': 'Jaket Denim',
      'id': 'KAI-LPR-260503-003', // ID Unik Berbeda
      'date': '17 Mei 2026, 14:00',
      'status': 'Ditutup',
      'statusColor': const Color(0xFFF8FAFC),
      'statusTextColor': const Color(0xFF64748B),
      'category': 'Tas & Pakaian',
      'image':
          'https://images.unsplash.com/photo-1551028719-00167b16eac5?q=80&w=200',
    },
  ];

  // Fungsi Pop-up Konfirmasi Hapus
  void _showDeleteConfirmation(BuildContext context, int index, String itemId) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          backgroundColor: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Color(0xFFFEE2E2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.delete_forever_rounded,
                    color: Color(0xFFEF4444),
                    size: 32,
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Hapus Laporan Kehilangan?',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A),
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 10),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF64748B),
                      height: 1.5,
                      fontFamily: 'sans-serif',
                    ),
                    children: [
                      const TextSpan(
                        text:
                            'Apakah Anda yakin ingin menghapus laporan dengan ID ',
                      ),
                      TextSpan(
                        text: itemId,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      const TextSpan(
                        text: '? Tindakan ini tidak dapat dibatalkan.',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () => Navigator.pop(context),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                            side: const BorderSide(color: Color(0xFFE2E8F0)),
                          ),
                        ),
                        child: const Text(
                          'Batal',
                          style: TextStyle(
                            color: Color(0xFF64748B),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          setState(() {
                            laporanData.removeWhere(
                              (element) => element['id'] == itemId,
                            );
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Laporan $itemId berhasil dihapus'),
                              behavior: SnackBarBehavior.floating,
                              backgroundColor: const Color(0xFF334155),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFEF4444),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          'Ya, Hapus',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // 3. SEKARANG JALUR NAVIGASI UTK MENUJU HALAMAN ADD_LAPORAN SUDAH AKTIF
      floatingActionButton: Container(
        margin: const EdgeInsets.only(
          bottom: 90,
        ), // Memberi celah aman di atas CustomNavBar melayang
        child: FloatingActionButton(
          onPressed: () {
            // Berpindah ke halaman Lapor Kehilangan menggunakan push biasa
            // agar Navbar utama di background layout kamu tetap terjaga
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AddLaporanPage()),
            );
          },
          backgroundColor: const Color(0xFF1E3A8A),
          shape: const CircleBorder(),
          child: const Icon(
            SolarIconsOutline.pen,
            color: Colors.white,
            size: 24,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER TITLE
          Padding(
            padding: EdgeInsets.only(
              left: 24,
              right: 24,
              top: MediaQuery.of(context).padding.top + 20,
              bottom: 16,
            ),
            child: const Text(
              'Laporan Kehilangan',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E293B),
              ),
            ),
          ),

          // HORIZONTAL FILTER KATEGORI BARANG
          SizedBox(
            height: 38,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: filters.length,
              itemBuilder: (context, index) {
                final isSelected = selectedFilter == filters[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () =>
                        setState(() => selectedFilter = filters[index]),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFEA580C)
                            : const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          filters[index],
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? Colors.white
                                : const Color(0xFF64748B),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 24),

          // LIST KARTU LAPORAN
          Expanded(
            child: ListView.builder(
              physics: const ClampingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 110),
              itemCount: laporanData.length,
              itemBuilder: (context, index) {
                final item = laporanData[index];

                if (selectedFilter != 'Semua' &&
                    item['category'] != selectedFilter) {
                  return const SizedBox.shrink();
                }

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Stack(
                    children: [
                      // Card Utama Laporan Kehilangan
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: const Color(0xFFF1F5F9),
                            width: 1.5,
                          ),
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.network(
                                item['image'],
                                width: 76,
                                height: 76,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item['title'],
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF1E293B),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'ID : ${item['id']}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF94A3B8),
                                    ),
                                  ),
                                  Text(
                                    'Diajukan ${item['date']}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF94A3B8),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: item['statusColor'],
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      item['status'],
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: item['statusTextColor'],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Tombol Tempat Sampah Minimalis
                      Positioned(
                        top: 14,
                        right: 14,
                        child: GestureDetector(
                          onTap: () => _showDeleteConfirmation(
                            context,
                            index,
                            item['id'],
                          ),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: const Color(0xFFEBEFF4),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Center(
                              child: Icon(
                                SolarIconsOutline.trashBinMinimalistic,
                                color: Color(0xFF94A3B8),
                                size: 18,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
