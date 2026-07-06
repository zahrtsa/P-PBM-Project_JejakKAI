import 'package:jejakkai/global_libraries.dart';

class DetailLaporanPetugasPage extends StatefulWidget {
  final LaporanEntity laporan;
  const DetailLaporanPetugasPage({super.key, required this.laporan});

  @override
  State<DetailLaporanPetugasPage> createState() =>
      _DetailLaporanPetugasPageState();
}

class _DetailLaporanPetugasPageState extends State<DetailLaporanPetugasPage> {
  late String _currentStatus;

  @override
  void initState() {
    super.initState();
    _currentStatus = widget.laporan.status;
  }

  void _showStatusPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (bottomSheetContext) {
        final List<String> statusOptions = ['Diproses', 'Ditemukan', 'Selesai'];

        return Container(
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: 28,
            bottom: MediaQuery.of(bottomSheetContext).padding.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Perbarui Status Laporan',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F284D),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Tentukan status penanganan terbaru untuk laporan kehilangan ini.',
                style: TextStyle(fontSize: 13, color: Color(0xFF64748B)),
              ),
              const SizedBox(height: 18),
              Column(
                children: statusOptions.map((status) {
                  final isSelected =
                      _currentStatus.toLowerCase() == status.toLowerCase();
                  return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF1E3A8A).withOpacity(0.05)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      title: Text(
                        status,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? const Color(0xFF1E3A8A)
                              : const Color(0xFF334155),
                        ),
                      ),
                      trailing: isSelected
                          ? const Icon(
                              Icons.check_circle_rounded,
                              color: Color(0xFF1E3A8A),
                            )
                          : null,
                      onTap: () {
                        Navigator.pop(bottomSheetContext);
                        _updateStatus(status);
                      },
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        );
      },
    );
  }

  void _updateStatus(String newStatus) {
    setState(() {
      _currentStatus = newStatus;
    });

    context.read<LaporanBloc>().add(
      UpdateStatusLaporanEvent(id: widget.laporan.id, statusBaru: newStatus),
    );
  }

  Widget _buildInfoRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(8),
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
                    color: Color(0xFF94A3B8),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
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

  @override
  Widget build(BuildContext context) {
    final data = widget.laporan;

    return BlocListener<LaporanBloc, LaporanState>(
      listener: (context, state) {
        if (state is LaporanSuccessState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Laporan ${state.nomorLaporan} berhasil diperbarui!',
              ),
              backgroundColor: Colors.green,
            ),
          );
        } else if (state is LaporanErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Color(0xFF0F284D),
              size: 20,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            'Detail Pengelolaan Laporan',
            style: TextStyle(
              color: Color(0xFF0F284D),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(
            left: 24.0,
            right: 24.0,
            top: 20.0,
            bottom: 40.0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 220,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFE2E8F0),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.02),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                  image: data.imageUrl != null && data.imageUrl!.isNotEmpty
                      ? DecorationImage(
                          image: NetworkImage(data.imageUrl!),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: data.imageUrl == null || data.imageUrl!.isEmpty
                    ? const Icon(
                        SolarIconsOutline.box,
                        size: 48,
                        color: Color(0xFF94A3B8),
                      )
                    : null,
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    data.nomorLaporan,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF94A3B8),
                    ),
                  ),
                  SharedWidgets.statusBadge(statusLabel: _currentStatus),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                data.title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F284D),
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 24),

              SharedWidgets.titleLabel('INFORMASI KEHILANGAN'),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(
                  left: 16,
                  right: 16,
                  top: 20,
                  bottom: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  children: [
                    _buildInfoRow(
                      'Kategori Barang',
                      data.category,
                      SolarIconsOutline.widget,
                    ),
                    _buildInfoRow(
                      'Tipe Lokasi Utama',
                      data.locationType,
                      SolarIconsOutline.mapPoint,
                    ),
                    if (data.locationType.toLowerCase() == 'kereta') ...[
                      _buildInfoRow(
                        'Rute Perjalanan Kereta',
                        '${data.routeFrom} ➔ ${data.routeTo}',
                        SolarIconsOutline.streetsNavigation,
                      ),
                    ] else ...[
                      _buildInfoRow(
                        'Nama Stasiun Pemberhentian',
                        data.station ?? '-',
                        SolarIconsOutline.home,
                      ),
                    ],
                    _buildInfoRow(
                      'Posisi Detail / Area Spesifik',
                      data.specificArea,
                      SolarIconsOutline.streets,
                    ),
                    _buildInfoRow(
                      'Waktu Prakiraan Kejadian',
                      "${data.incidentTime.day}/${data.incidentTime.month}/${data.incidentTime.year}",
                      SolarIconsOutline.calendarDate,
                    ),
                    _buildInfoRow(
                      'Deskripsi Fisik Ciri Tambahan',
                      data.description,
                      SolarIconsOutline.notes,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // 👥 KARTU CONTAINER 2: INFORMASI DETAIL KONTAK PELAPOR
              SharedWidgets.titleLabel('KONTAK PELAPOR (PENUMPANG)'),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(
                  left: 16,
                  right: 16,
                  top: 20,
                  bottom: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  children: [
                    _buildInfoRow(
                      'Nama Lengkap Pemilik',
                      data.reporterName,
                      SolarIconsOutline.user,
                    ),
                    _buildInfoRow(
                      'Nomor Kontak WhatsApp',
                      data.whatsapp,
                      SolarIconsOutline.phone,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        bottomNavigationBar: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 12,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: SafeArea(
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () => _showStatusPicker(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E3A8A),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(SolarIconsOutline.pen2, color: Colors.white, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'Perbarui Status Laporan',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
