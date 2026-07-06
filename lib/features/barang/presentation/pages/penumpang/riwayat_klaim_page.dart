import 'package:flutter/material.dart';
import 'package:jejakkai/global_libraries.dart';
import 'package:jejakkai/routes.dart';

class RiwayatKlaimPage extends StatefulWidget {
  const RiwayatKlaimPage({super.key});

  @override
  State<RiwayatKlaimPage> createState() => _RiwayatKlaimPageState();
}

class _RiwayatKlaimPageState extends State<RiwayatKlaimPage> {
  String selectedFilter = 'Semua';
  final List<String> filters = [
    'Semua',
    'Menunggu Konfirmasi',
    'Disetujui',
    'Ditolak',
  ];

  @override
  void initState() {
    super.initState();
    context.read<ClaimBloc>().add(FetchRiwayatKlaimEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: MediaQuery.of(context).padding.top + 20,
              bottom: 10,
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Riwayat Klaim',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E3A8A),
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Pantau status pengajuan klaim barang temuanmu',
                  style: TextStyle(fontSize: 13, color: Colors.grey),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: InkWell(
              onTap: () {
                print(
                  "Membuka halaman All Barang secara langsung lewat Cara 2...",
                );

                Navigator.of(context, rootNavigator: true).push(
                  MaterialPageRoute(
                    builder: (context) => const AllBarangPage(),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(15),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1E3A8A), Color(0xFF3B5998)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF1E3A8A).withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.search_rounded,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Cari Barang Temuan?',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          Text(
                            'Klik di sini untuk melihat semua daftar barang',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: Colors.white,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 3. TAB FILTER CHIPS (Badge Kategori)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: SizedBox(
              height: 38,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: filters.length,
                itemBuilder: (context, index) {
                  final filterName = filters[index];
                  final isSelected = selectedFilter == filterName;

                  String displayLabel = filterName;
                  if (filterName == 'Menunggu Konfirmasi') {
                    displayLabel = 'Diproses';
                  }

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: SharedWidgets.categoryItem(
                      label: displayLabel,
                      isSelected: isSelected,
                      isActiveGray: true,
                      onTap: () {
                        setState(() {
                          selectedFilter = filterName;
                        });
                      },
                    ),
                  );
                },
              ),
            ),
          ),

          // 4. DAFTAR RIWAYAT KLAIM
          Expanded(
            child: BlocBuilder<ClaimBloc, ClaimState>(
              builder: (context, state) {
                if (state is ClaimLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: Color(0xFF1E3A8A)),
                  );
                }

                if (state is ClaimError) {
                  return Center(child: Text(state.message));
                }

                if (state is RiwayatKlaimLoaded) {
                  final listKlaimAsli = state.riwayat;

                  final filteredData = listKlaimAsli.where((item) {
                    if (selectedFilter == 'Semua') return true;
                    final statusDb =
                        (item['status_klaim'] ?? 'Menunggu Konfirmasi')
                            .toString();
                    return statusDb.toLowerCase() ==
                        selectedFilter.toLowerCase();
                  }).toList();

                  if (filteredData.isEmpty) {
                    return _buildEmptyState();
                  }

                  return ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                    itemCount: filteredData.length,
                    itemBuilder: (context, index) {
                      final item = filteredData[index];

                      final idClaim = (item['nomor_klaim'] ?? item['id'] ?? '')
                          .toString();
                      final status =
                          (item['status_klaim'] ?? 'Menunggu Konfirmasi')
                              .toString();
                      final imageUrl = (item['bukti_foto_url'] ?? '')
                          .toString();
                      final title =
                          (item['found_items']?['nama_barang'] ??
                                  item['nama_barang'] ??
                                  'Klaim Barang')
                              .toString();

                      String rawDate = (item['created_at'] ?? '-').toString();
                      final date = rawDate.length > 10
                          ? rawDate.substring(0, 10)
                          : rawDate;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context, rootNavigator: true).push(
                              MaterialPageRoute(
                                builder: (context) =>
                                    DetailRiwayatKlaimPage(item: item),
                              ),
                            );
                          },
                          child: SharedWidgets.claimHistoryCard(
                            title: title,
                            idClaim: idClaim,
                            date: date,
                            statusLabel: status,
                            imageUrl: imageUrl,
                            onDelete: () {
                              _showDeleteConfirmation(context, idClaim);
                            },
                          ),
                        ),
                      );
                    },
                  );
                }

                return _buildEmptyState();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            SolarIconsOutline.document,
            size: 52,
            color: Color(0xFFCBD5E1),
          ),
          const SizedBox(height: 12),
          Text(
            'Belum ada riwayat pengajuan klaim',
            style: TextStyle(color: Colors.grey[500], fontSize: 13),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, String idClaim) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Batalkan Pengajuan?'),
          content: Text(
            'Apakah Anda yakin ingin membatalkan dan menghapus data pengajuan klaim dengan Nomor $idClaim?',
          ),
          actions: [
            TextButton(
              child: const Text(
                'Kembali',
                style: TextStyle(color: Colors.grey),
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: const Text(
                'Ya, Batalkan',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Fitur pembatalan klaim sedang dalam pengembangan',
                    ),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
