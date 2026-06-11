import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart'; // Import Solar Icons untuk ikon card yang minimalis bolong
import '../../../../core/utils/shared_widgets.dart';
import 'all_barang_page.dart'; // Import halaman daftar barang
import 'detail_riwayat_klaim_page.dart'; // Import halaman detail riwayat yang baru dibuat

class RiwayatKlaimPage extends StatefulWidget {
  const RiwayatKlaimPage({super.key});

  @override
  State<RiwayatKlaimPage> createState() => _RiwayatKlaimPageState();
}

class _RiwayatKlaimPageState extends State<RiwayatKlaimPage> {
  String selectedFilter = 'Semua';
  final List<String> filters = ['Semua', 'Diproses', 'Diterima', 'Ditolak'];

  // Data Dummy untuk UI
  List<Map<String, dynamic>> riwayatData = [
    {
      'title': 'Ransel Coklat',
      'id': 'KAI-260503-001',
      'date': '15 Mei 2026, 08:30',
      'status': 'diproses',
      'category': 'Tas & Koper',
      'location': 'Stasiun Gambir',
      'rute': 'Jakarta – Bandung',
      'description':
          'Tas ransel berwarna cokelat tua dengan aksen kulit pada bagian ritsleting. Terdapat gantungan kunci berbentuk miniatur kereta di sisi kanan. Kondisi fisik bersih.',
      'image':
          'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?q=80&w=200',
    },
    {
      'title': 'Totebag - Karakter',
      'id': 'KAI-260503-002',
      'date': '15 Mei 2026, 08:30',
      'status': 'diterima',
      'category': 'Tas & Koper',
      'location': 'Stasiun Yogyakarta',
      'rute': 'Solo – Yogyakarta',
      'description':
          'Totebag kain berwarna putih tulang dengan gambar karakter animasi di bagian depan. Tali tas berwarna hitam tebal.',
      'image':
          'https://images.unsplash.com/photo-1544816155-12df9643f363?q=80&w=200',
    },
    {
      'title': 'Kotak Makan',
      'id': 'KAI-260503-003',
      'date': '15 Mei 2026, 08:30',
      'status': 'ditolak',
      'category': 'Makanan & Minuman',
      'location': 'Di dalam Kereta (KA Argo Dwipangga)',
      'rute': 'Jakarta – Solo',
      'description':
          'Kotak makan plastik berwarna hijau neon merk Tupperware. Terdapat goresan halus di bagian tutup atas.',
      'image':
          'https://images.unsplash.com/photo-1606787366850-de6330128bfc?q=80&w=200',
    },
  ];

  // --- FUNCTION: DIALOG KONFIRMASI HAPUS (TETAP IKON LAMA) ---
  void _showDeleteConfirmation(
    BuildContext context,
    int index,
    String claimId,
  ) {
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
                    Icons
                        .delete_forever_rounded, // Pop-up tetap menggunakan ikon ini sesuai request
                    color: Color(0xFFEF4444),
                    size: 32,
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Hapus Riwayat Klaim?',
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
                    ),
                    children: [
                      const TextSpan(
                        text:
                            'Apakah Anda yakin ingin menghapus klaim dengan ID ',
                      ),
                      TextSpan(
                        text: claimId,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E293B),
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
                            fontSize: 14,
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
                            riwayatData.removeAt(index);
                          });

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Riwayat klaim $claimId berhasil dihapus',
                              ),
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
                            fontSize: 14,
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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AllBarangPage()),
          );
        },
        backgroundColor: const Color(0xFF1E3A8A),
        icon: const Icon(Icons.search_rounded, color: Colors.white, size: 20),
        label: const Text(
          'Cari Barang',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER & TITLE
          Padding(
            padding: EdgeInsets.only(
              left: 24,
              right: 24,
              top: MediaQuery.of(context).padding.top + 20,
              bottom: 12,
            ),
            child: const Text(
              'Riwayat Klaim Barang',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E293B),
              ),
            ),
          ),

          // BANNER KEHILANGAN
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFF7ED), Color(0xFFFFEDD5)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFFFEDD5)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    decoration: const BoxDecoration(
                      color: Color(0xFFEA580C),
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text(
                        '!',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Kehilangan barang di kereta?',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF7C2D12),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Lihat daftar semua barang temuan petugas di sini.',
                          style: TextStyle(
                            fontSize: 11,
                            color: const Color(0xFF9A3412).withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AllBarangPage(),
                        ),
                      );
                    },
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.all(8),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    icon: const Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: Color(0xFFEA580C),
                      size: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          // HORIZONTAL FILTER STATUS
          SizedBox(
            height: 36,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: filters.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: SharedWidgets.categoryItem(
                    label: filters[index],
                    isSelected: selectedFilter == filters[index],
                    isActiveGray: true,
                    onTap: () {
                      setState(() => selectedFilter = filters[index]);
                    },
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 20),

          // LIST RIWAYAT KLAIM BARANG
          Expanded(
            child: ListView.builder(
              physics: const ClampingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 100),
              itemCount: riwayatData.length,
              itemBuilder: (context, index) {
                final item = riwayatData[index];

                if (selectedFilter != 'Semua' &&
                    item['status'] != selectedFilter.toLowerCase()) {
                  return const SizedBox.shrink();
                }

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Stack(
                    children: [
                      // 1. Kartu Utama dari SharedWidgets
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  DetailRiwayatKlaimPage(item: item),
                            ),
                          );
                        },
                        child: SharedWidgets.claimHistoryCard(
                          title: item['title'],
                          idClaim: item['id'],
                          date: item['date'],
                          statusLabel: item['status'],
                          imageUrl: item['image'],
                          onDelete:
                              () {}, // Dikosongkan agar digantikan Stack tombol di atasnya
                        ),
                      ),

                      // 2. Tombol Trash Menggunakan Ikon Minimalis Bolong (Solar Icon)
                      Positioned(
                        top:
                            14, // Disesuaikan sedikit posisinya agar pas menutupi area tombol asli
                        right: 14,
                        child: GestureDetector(
                          onTap: () {
                            _showDeleteConfirmation(
                              context,
                              index,
                              item['id'] ?? 'KAI-XXXXX',
                            );
                          },
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              // WARNA BARU: Abu-abu yang lebih muda, bersih, dan soft
                              color: const Color(0xFFEBEFF4),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Center(
                              child: Icon(
                                SolarIconsOutline.trashBinMinimalistic,
                                // WARNA BARU: Abu-abu yang lebih tebal/gelap agar kontrasnya pas dan ikonnya "keluar"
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
