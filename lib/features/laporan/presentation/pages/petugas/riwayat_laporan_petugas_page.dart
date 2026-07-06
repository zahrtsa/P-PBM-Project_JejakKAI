import 'package:jejakkai/global_libraries.dart';

class RiwayatLaporanPetugasPage extends StatefulWidget {
  const RiwayatLaporanPetugasPage({super.key});

  @override
  State<RiwayatLaporanPetugasPage> createState() =>
      _RiwayatLaporanPetugasPageState();
}

class _RiwayatLaporanPetugasPageState extends State<RiwayatLaporanPetugasPage> {
  String _selectedStatusCategory = 'Semua';

  final List<String> _statusCategories = [
    'Semua',
    'Diproses',
    'Ditemukan',
    'Selesai',
  ];

  @override
  void initState() {
    super.initState();
    _fetchLaporan();
  }

  void _fetchLaporan() {
    context.read<LaporanBloc>().add(LoadRiwayatLaporanEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Daftar Laporan Masuk',
          style: TextStyle(
            color: Color(0xFF0F284D),
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: -0.5,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                children: _statusCategories.map((category) {
                  final isSelected = _selectedStatusCategory == category;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: SharedWidgets.categoryItem(
                      label: category,
                      isSelected: isSelected,
                      isActiveGray: true,
                      onTap: () {
                        setState(() {
                          _selectedStatusCategory = category;
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          Expanded(
            child: BlocBuilder<LaporanBloc, LaporanState>(
              builder: (context, state) {
                if (state is LaporanLoadingState) {
                  return SharedWidgets.loadingIndicator();
                } else if (state is RiwayatLaporanLoadedState) {
                  final rawLaporan = state.riwayatLaporan;

                  final listLaporan = rawLaporan.where((laporan) {
                    if (_selectedStatusCategory == 'Semua') return true;
                    return (laporan.status ?? '')
                            .toString()
                            .trim()
                            .toLowerCase() ==
                        _selectedStatusCategory.toLowerCase();
                  }).toList();

                  if (listLaporan.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            SolarIconsOutline.fileText,
                            size: 44,
                            color: const Color(0xFF94A3B8).withOpacity(0.5),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Tidak ada laporan status "$_selectedStatusCategory"',
                            style: const TextStyle(
                              color: Color(0xFF64748B),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.only(
                      top: 20.0,
                      left: 24.0,
                      right: 24.0,
                      bottom: 120.0,
                    ),
                    itemCount: listLaporan.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      final item = listLaporan[index];

                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: const Color(0xFFE2E8F0),
                            width: 1.2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.015),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      DetailLaporanPetugasPage(laporan: item),
                                ),
                              ).then((_) => _fetchLaporan());
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 78,
                                    height: 78,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF1F5F9),
                                      borderRadius: BorderRadius.circular(12),
                                      image:
                                          item.imageUrl != null &&
                                              item.imageUrl!.isNotEmpty
                                          ? DecorationImage(
                                              image: NetworkImage(
                                                item.imageUrl!,
                                              ),
                                              fit: BoxFit.cover,
                                            )
                                          : null,
                                    ),
                                    child:
                                        item.imageUrl == null ||
                                            item.imageUrl!.isEmpty
                                        ? const Icon(
                                            SolarIconsOutline.box,
                                            color: Color(0xFF94A3B8),
                                            size: 24,
                                          )
                                        : null,
                                  ),
                                  const SizedBox(width: 14),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                item.nomorLaporan ?? '',
                                                style: const TextStyle(
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.bold,
                                                  color: Color(0xFF94A3B8),
                                                  letterSpacing: 0.3,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                            const SizedBox(width: 6),
                                            SharedWidgets.statusBadge(
                                              statusLabel: item.status ?? '',
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          item.title ?? '',
                                          style: const TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF0F284D),
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 8),
                                        Row(
                                          children: [
                                            const Icon(
                                              SolarIconsOutline.mapPoint,
                                              size: 14,
                                              color: Color(0xFF94A3B8),
                                            ),
                                            const SizedBox(width: 4),
                                            Expanded(
                                              child: Text(
                                                (item.locationType ?? '')
                                                            .toLowerCase() ==
                                                        'kereta'
                                                    ? '${item.routeFrom} ➔ ${item.routeTo}'
                                                    : item.station ?? '-',
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  color: Color(0xFF64748B),
                                                  fontWeight: FontWeight.w500,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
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
                          ),
                        ),
                      );
                    },
                  );
                } else if (state is LaporanErrorState) {
                  return Center(
                    child: Text(
                      'Gagal memuat data: ${state.message}',
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }
                return const Center(child: Text('Memulai memuat data...'));
              },
            ),
          ),
        ],
      ),
    );
  }
}
