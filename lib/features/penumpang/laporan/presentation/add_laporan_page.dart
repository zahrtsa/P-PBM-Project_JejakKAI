import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';
import '../../../../core/utils/shared_widgets.dart'; // Sesuaikan path menuju file SharedWidgets kamu

class AddLaporanPage extends StatefulWidget {
  const AddLaporanPage({super.key});

  @override
  State<AddLaporanPage> createState() => _AddLaporanPageState();
}

class _AddLaporanPageState extends State<AddLaporanPage> {
  final _formKey = GlobalKey<FormState>();

  // State Form
  String? selectedCategory;
  String? selectedStation; // State untuk menyimpan stasiun terpilih
  String lokasiKejadian = 'Kereta'; // Default Pilihan: Kereta
  DateTime? selectedDateTime;

  // Controller Input
  final TextEditingController _namaBarangController = TextEditingController();
  final TextEditingController _deskripsiController = TextEditingController();
  final TextEditingController _ruteBerangkatController =
      TextEditingController();
  final TextEditingController _ruteTujuanController = TextEditingController();
  final TextEditingController _areaSpesifikController = TextEditingController();
  final TextEditingController _waktuController = TextEditingController();
  final TextEditingController _namaPelaporController = TextEditingController();
  final TextEditingController _whatsappController = TextEditingController();

  final List<String> kategoriList = [
    'Elektronik',
    'Dokumen',
    'Tas & Pakaian',
    'Perhiasan',
  ];

  // List stasiun untuk opsi ketika memilih lokasi "Stasiun"
  final List<String> stasiunList = [
    'Stasiun Gambir',
    'Stasiun Pasar Senen',
    'Stasiun Bandung',
    'Stasiun Yogyakarta',
    'Stasiun Surabaya Pasarturi',
  ];

  // Helper formatting waktu agar rapi
  String _getFormattedBadgeText(DateTime dt) {
    final List<String> namaHari = [
      'Minggu',
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
    ];
    final List<String> namaBulan = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];

    String hari = namaHari[dt.weekday % 7];
    String bulan = namaBulan[dt.month - 1];
    String minute = dt.minute.toString().padLeft(2, '0');
    String hour = dt.hour.toString().padLeft(2, '0');

    return "$hari, ${dt.day} $bulan ${dt.year} • Pukul $hour:$minute WIB";
  }

  // Fungsi date & time picker
  Future<void> _pickDateTime(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2025),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF1E3A8A),
              onPrimary: Colors.white,
              onSurface: Color(0xFF1E293B),
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFFEA580C),
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(
                primary: Color(0xFF1E3A8A),
                onPrimary: Colors.white,
                onSurface: Color(0xFF1E293B),
              ),
            ),
            child: child!,
          );
        },
      );

      if (pickedTime != null) {
        setState(() {
          selectedDateTime = DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            pickedTime.hour,
            pickedTime.minute,
          );

          String day = selectedDateTime!.day.toString().padLeft(2, '0');
          String month = selectedDateTime!.month.toString().padLeft(2, '0');
          String year = selectedDateTime!.year.toString();
          String hour = selectedDateTime!.hour.toString().padLeft(2, '0');
          String minute = selectedDateTime!.minute.toString().padLeft(2, '0');

          _waktuController.text = "$day/$month/$year $hour:$minute";
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Color(0xFF1E293B),
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Lapor Kehilangan',
          style: TextStyle(
            color: Color(0xFF1E293B),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Laporkan kehilangan barang anda dengan melengkapi formulir dibawah ini !',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF64748B),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 24),

                // ================= SECTION 1: IDENTITAS BARANG =================
                _buildSectionTitle('1. Identitas Barang'),

                _buildFieldLabel('Nama Barang'),
                TextFormField(
                  controller: _namaBarangController,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF0F172A),
                  ),
                  decoration: SharedWidgets.customInputDecoration(
                    hintText: 'contoh : Keychain Merah',
                  ),
                ),

                _buildFieldLabel('Kategori Barang'),
                _buildDropdownCategoryField(),

                _buildFieldLabel('Upload Foto'),
                SharedWidgets.uploadPhotoBox(
                  onTap: () {
                    // Integrasi fungsi image picker Anda di sini
                  },
                ),

                _buildFieldLabel('Deskripsi'),
                _buildTextAreaField(
                  _deskripsiController,
                  "Ceritakan ciri-ciri barang tersebut (contoh: 'Ransel merek Polo, ada gantungan kunci beruang kecil')",
                ),
                const SizedBox(height: 24),

                // ================= SECTION 2: DETAIL KEJADIAN =================
                _buildSectionTitle('2. Detail Kejadian'),

                _buildFieldLabel('Pilih Lokasi Kejadian yang Memungkinkan'),
                _buildLocationToggle(),

                // KONDISI DINAMIS: Mengikuti status button toggle lokasi kejadian
                if (lokasiKejadian == 'Kereta') ...[
                  _buildFieldLabel('Pilih Rute Kereta'),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _ruteBerangkatController,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF0F172A),
                          ),
                          decoration: SharedWidgets.customInputDecoration(
                            hintText: 'Rute Berangkat',
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _ruteTujuanController,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF0F172A),
                          ),
                          decoration: SharedWidgets.customInputDecoration(
                            hintText: 'Rute Tujuan',
                          ),
                        ),
                      ),
                    ],
                  ),
                ] else ...[
                  _buildFieldLabel('Pilih Stasiun'),
                  _buildDropdownStationField(),
                ],

                _buildFieldLabel('Lokasi Area Spesifik'),
                TextFormField(
                  controller: _areaSpesifikController,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF0F172A),
                  ),
                  decoration: SharedWidgets.customInputDecoration(
                    hintText: 'Nomor gerbong kereta atau posisi dekat pintu',
                  ),
                ),

                _buildFieldLabel('Perkiraan Waktu'),
                _buildDatePickerField(context),

                if (selectedDateTime != null) ...[
                  const SizedBox(height: 10),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFECFDF5),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFFA7F3D0),
                        width: 1.2,
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          SolarIconsBold.clockSquare,
                          color: Color(0xFF059669),
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            _getFormattedBadgeText(selectedDateTime!),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF047857),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 24),

                // ================= SECTION 3: IDENTITAS PELAPOR =================
                _buildSectionTitle('3. Identitas Pelapor'),

                _buildFieldLabel('Nama Lengkap'),
                TextFormField(
                  controller: _namaPelaporController,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF0F172A),
                  ),
                  decoration: SharedWidgets.customInputDecoration(
                    hintText: 'contoh : Ray Wicaksara',
                  ),
                ),

                _buildFieldLabel('Nomor WhatsApp'),
                TextFormField(
                  controller: _whatsappController,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF0F172A),
                  ),
                  decoration: SharedWidgets.customInputDecoration(
                    hintText: '08XXXXXXXXXX',
                  ),
                ),

                const SizedBox(height: 36),

                // SUBMIT UTAMA
                SharedWidgets.primaryOrangeButton(
                  text: 'SUBMIT',
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // Jalankan fungsi simpan data laporan Anda di sini
                    }
                  },
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- REUSABLE COMPONENT WIDGETS ---

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: Color(0xFF1E3A8A),
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 6),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Color(0xFF334155),
        ),
      ),
    );
  }

  Widget _buildDropdownCategoryField() {
    return DropdownButtonFormField<String>(
      value: selectedCategory,
      alignment: AlignmentDirectional
          .bottomStart, // PERBAIKAN: Menu popup otomatis jatuh ke bawah input
      dropdownColor: Colors.white,
      borderRadius: BorderRadius.circular(12),
      menuMaxHeight: 250,
      hint: const Text(
        'Pilih Kategori',
        style: TextStyle(color: Color(0xFF94A3B8), fontSize: 13),
      ),
      items: kategoriList.map((String category) {
        return DropdownMenuItem<String>(
          value: category,
          child: Text(
            category,
            style: const TextStyle(fontSize: 14, color: Color(0xFF334155)),
          ),
        );
      }).toList(),
      onChanged: (value) => setState(() => selectedCategory = value),
      icon: const Icon(
        SolarIconsOutline.altArrowDown,
        size: 18,
        color: Color(0xFF64748B),
      ),
      decoration: SharedWidgets.customInputDecoration(
        hintText: 'Pilih Kategori',
      ),
    );
  }

  Widget _buildDropdownStationField() {
    return DropdownButtonFormField<String>(
      value: selectedStation,
      alignment: AlignmentDirectional
          .bottomStart, // PERBAIKAN: Menu popup otomatis jatuh ke bawah input
      dropdownColor: Colors.white,
      borderRadius: BorderRadius.circular(12),
      menuMaxHeight: 250,
      hint: const Text(
        'Pilih Stasiun',
        style: TextStyle(color: Color(0xFF94A3B8), fontSize: 13),
      ),
      items: stasiunList.map((String station) {
        return DropdownMenuItem<String>(
          value: station,
          child: Text(
            station,
            style: const TextStyle(fontSize: 14, color: Color(0xFF334155)),
          ),
        );
      }).toList(),
      onChanged: (value) => setState(() => selectedStation = value),
      icon: const Icon(
        SolarIconsOutline.altArrowDown,
        size: 18,
        color: Color(0xFF64748B),
      ),
      decoration: SharedWidgets.customInputDecoration(
        hintText: 'Pilih Stasiun',
      ),
    );
  }

  Widget _buildTextAreaField(TextEditingController controller, String hint) {
    return TextFormField(
      controller: controller,
      maxLines: 4,
      style: const TextStyle(fontSize: 14, color: Color(0xFF0F172A)),
      decoration: SharedWidgets.customInputDecoration(hintText: hint),
    );
  }

  Widget _buildLocationToggle() {
    return Row(
      children: [
        Expanded(
          child: _buildToggleButton('Kereta', lokasiKejadian == 'Kereta'),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildToggleButton('Stasiun', lokasiKejadian == 'Stasiun'),
        ),
      ],
    );
  }

  Widget _buildToggleButton(String label, bool isActive) {
    return GestureDetector(
      onTap: () {
        setState(() {
          lokasiKejadian = label;
        });
      },
      child: Container(
        height: 46,
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF1E3A8A) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActive ? const Color(0xFF1E3A8A) : const Color(0xFFE2E8F0),
            width: 1.5,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isActive ? Colors.white : const Color(0xFF94A3B8),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDatePickerField(BuildContext context) {
    return TextFormField(
      controller: _waktuController,
      readOnly: true,
      onTap: () => _pickDateTime(context),
      style: const TextStyle(fontSize: 14, color: Color(0xFF0F172A)),
      decoration: SharedWidgets.customInputDecoration(
        hintText: 'Pilih tanggal dan waktu',
        suffixIcon: const Icon(
          SolarIconsOutline.calendar,
          size: 20,
          color: Color(0xFF64748B),
        ),
      ),
    );
  }
}
