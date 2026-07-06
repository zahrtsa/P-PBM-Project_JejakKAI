import 'package:jejakkai/global_libraries.dart';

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

  @override
  void initState() {
    super.initState();
    _refreshData();
  }

  void _refreshData() {
    context.read<LaporanBloc>().add(LoadRiwayatLaporanEvent());
  }

  void _showDeleteConfirmation(BuildContext context, String idLaporan) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Laporan?'),
          content: const Text('Apakah Anda yakin ingin menghapus laporan ini?'),
          actions: [
            TextButton(
              child: const Text('Batal', style: TextStyle(color: Colors.grey)),
              onPressed: () => Navigator.of(dialogContext).pop(),
            ),
            TextButton(
              child: const Text(
                'Hapus',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onPressed: () {
                // Eksekusi event hapus ke BLoC
                context.read<LaporanBloc>().add(DeleteLaporanEvent(idLaporan));
                Navigator.of(dialogContext).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Riwayat Laporan',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E3A8A),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Pantau perkembangan status pencarian barang kehilanganmu',
                        style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),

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
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: SharedWidgets.categoryItem(
                            label: filterName,
                            isSelected: selectedFilter == filterName,
                            isActiveGray: true,
                            onTap: () =>
                                setState(() => selectedFilter = filterName),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async => _refreshData(),
                    child: BlocConsumer<LaporanBloc, LaporanState>(
                      listener: (context, state) {
                        if (state is LaporanErrorState) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Gagal: ${state.message}')),
                          );
                        }
                      },
                      builder: (context, state) {
                        if (state is LaporanLoadingState) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        List<dynamic> allLaporan = [];
                        if (state is RiwayatLaporanLoadedState) {
                          allLaporan = state.riwayatLaporan;
                        }

                        final filteredData = allLaporan.where((item) {
                          if (selectedFilter == 'Semua') return true;
                          return item.category.toLowerCase() ==
                              selectedFilter.toLowerCase();
                        }).toList();

                        if (filteredData.isEmpty) {
                          return ListView(
                            children: [
                              SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.2,
                              ),
                              const Center(
                                child: Icon(
                                  SolarIconsOutline.document,
                                  size: 52,
                                  color: Color(0xFFCBD5E1),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Center(
                                child: Text(
                                  'Belum ada riwayat laporan kehilangan',
                                  style: TextStyle(
                                    color: Colors.grey[500],
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ],
                          );
                        }

                        return ListView.builder(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(20, 4, 20, 200),
                          itemCount: filteredData.length,
                          itemBuilder: (context, index) {
                            final item = filteredData[index];

                            // STANDARISASI STATUS BADGE
                            String dbStatus = (item.status ?? 'diproses')
                                .toString()
                                .toLowerCase();
                            if (dbStatus == 'diproses') {
                              dbStatus = 'menunggu konfirmasi';
                            }

                            final String targetId =
                                item.id ?? item.idLaporan ?? '';

                            return InkWell(
                              borderRadius: BorderRadius.circular(16),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        DetailRiwayatLaporanPage(laporan: item),
                                  ),
                                );
                              },
                              child: SharedWidgets.claimHistoryCard(
                                title: item.title,
                                idClaim: item.nomorLaporan ?? '-',
                                date:
                                    "${item.createdAt.day}/${item.createdAt.month}/${item.createdAt.year}",
                                statusLabel: dbStatus,
                                imageUrl:
                                    item.imageUrl ?? 'https://placehold.co/100',
                                onDelete: () {
                                  if (targetId.isNotEmpty) {
                                    _showDeleteConfirmation(context, targetId);
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'ID Laporan tidak ditemukan',
                                        ),
                                      ),
                                    );
                                  }
                                },
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),

          // LAYER 2: FLOATING ACTION BUTTON
          Positioned(
            bottom: 125,
            right: 20,
            child: FloatingActionButton(
              heroTag: 'fab_riwayat_solar_icon_final_v2',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AddLaporanPage(),
                  ),
                ).then((_) => _refreshData());
              },
              backgroundColor: const Color(0xFF1E3A8A),
              elevation: 4,
              shape: const CircleBorder(),
              child: const Icon(
                SolarIconsBold.documentAdd,
                color: Colors.white,
                size: 26,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
