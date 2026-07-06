import 'dart:io';
import 'package:jejakkai/global_libraries.dart';
import 'package:image_picker/image_picker.dart';

class AddLaporanPage extends StatefulWidget {
  final LaporanEntity? laporanLama;
  const AddLaporanPage({super.key, this.laporanLama});

  @override
  State<AddLaporanPage> createState() => _AddLaporanPageState();
}

class _AddLaporanPageState extends State<AddLaporanPage> {
  final _formKey = GlobalKey<FormState>();
  final ImagePicker _picker = ImagePicker();

  String? selectedCategory;
  String? selectedStation;
  String lokasiKejadian = 'Kereta';
  DateTime? selectedDateTime;

  File? _imageFile;
  String? _currentImageUrl;
  bool _isLoadingProfile = false;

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
  final List<String> stasiunList = [
    'Stasiun Gambir',
    'Stasiun Pasar Senen',
    'Stasiun Bandung',
    'Stasiun Yogyakarta',
  ];

  @override
  void initState() {
    super.initState();

    if (widget.laporanLama != null) {
      final data = widget.laporanLama!;
      _namaBarangController.text = data.title;
      selectedCategory = kategoriList.contains(data.category)
          ? data.category
          : null;
      lokasiKejadian = data.locationType.toLowerCase() == 'kereta'
          ? 'Kereta'
          : 'Stasiun';
      _areaSpesifikController.text = data.specificArea;
      selectedDateTime = data.incidentTime;
      _currentImageUrl = data.imageUrl;

      _waktuController.text =
          "${data.incidentTime.day}/${data.incidentTime.month}/${data.incidentTime.year} - ${data.incidentTime.hour.toString().padLeft(2, '0')}:${data.incidentTime.minute.toString().padLeft(2, '0')}";

      _deskripsiController.text = data.description;

      if (lokasiKejadian == 'Kereta') {
        _ruteBerangkatController.text = data.routeFrom ?? '';
        _ruteTujuanController.text = data.routeTo ?? '';
      } else {
        selectedStation = stasiunList.contains(data.station)
            ? data.station
            : null;
      }
    }

    _fetchUserProfileData();
  }

  Future<void> _fetchUserProfileData() async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return;

    setState(() {
      _isLoadingProfile = true;
    });

    try {
      final data = await Supabase.instance.client
          .from('profiles')
          .select('nama_lengkap, no_hp')
          .eq('id', user.id)
          .single();

      setState(() {
        _namaPelaporController.text = data['nama_lengkap'] ?? '';
        _whatsappController.text = data['no_hp'] ?? '';
      });
    } catch (e) {
      debugPrint("Gagal mengambil data profil otomatis: $e");

      if (widget.laporanLama != null) {
        _namaPelaporController.text = widget.laporanLama!.reporterName;
        _whatsappController.text = widget.laporanLama!.whatsapp;
      }
    } finally {
      setState(() {
        _isLoadingProfile = false;
      });
    }
  }

  @override
  void dispose() {
    _namaBarangController.dispose();
    _deskripsiController.dispose();
    _ruteBerangkatController.dispose();
    _ruteTujuanController.dispose();
    _areaSpesifikController.dispose();
    _waktuController.dispose();
    _namaPelaporController.dispose();
    _whatsappController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 75,
    );

    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  Future<void> _pickDateTime(BuildContext context) async {
    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: selectedDateTime ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (date != null) {
      final TimeOfDay? time = await showTimePicker(
        context: context,
        initialTime: selectedDateTime != null
            ? TimeOfDay(
                hour: selectedDateTime!.hour,
                minute: selectedDateTime!.minute,
              )
            : TimeOfDay.now(),
      );
      if (time != null) {
        setState(() {
          selectedDateTime = DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          );
          _waktuController.text =
              "${date.day}/${date.month}/${date.year} - ${time.format(context)}";
        });
      }
    }
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) return;

    if (_imageFile == null && _currentImageUrl == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Foto barang wajib diunggah!'),
          backgroundColor: Colors.amber,
        ),
      );
      return;
    }

    final String currentUserId =
        Supabase.instance.client.auth.currentUser?.id ?? '';

    if (currentUserId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Sesi pengguna tidak valid, silakan login ulang.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final String currentStatus = widget.laporanLama?.status ?? 'Diproses';
    final String nomorLaporanFinal =
        widget.laporanLama?.nomorLaporan ??
        IdGeneratorHelper.generateKehilanganId();

    final laporan = LaporanEntity(
      id: widget.laporanLama?.id ?? '',
      userId: currentUserId,
      nomorLaporan: nomorLaporanFinal,
      title: _namaBarangController.text,
      category: selectedCategory!,
      locationType: lokasiKejadian.toLowerCase(),
      station: lokasiKejadian == 'Stasiun' ? selectedStation : null,
      routeFrom: lokasiKejadian == 'Kereta'
          ? _ruteBerangkatController.text
          : null,
      routeTo: lokasiKejadian == 'Kereta' ? _ruteTujuanController.text : null,
      specificArea: _areaSpesifikController.text,
      incidentTime: selectedDateTime ?? DateTime.now(),
      reporterName: _namaPelaporController.text,
      whatsapp: _whatsappController.text,
      description: _deskripsiController.text,
      status: currentStatus,
      imageUrl: _currentImageUrl,
      createdAt: widget.laporanLama?.createdAt ?? DateTime.now(),
    );

    if (widget.laporanLama != null) {
      context.read<LaporanBloc>().add(
        UpdateLaporanEvent(laporan, imageFile: _imageFile),
      );
    } else {
      context.read<LaporanBloc>().add(
        CreateLaporanEvent(laporan, imageFile: _imageFile),
      );
    }
  }

  Widget _buildFieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Color(0xFF1E293B),
        ),
      ),
    );
  }

  Widget _buildToggleButton(String label, bool isSelected) {
    return OutlinedButton(
      onPressed: () => setState(() => lokasiKejadian = label),
      style: OutlinedButton.styleFrom(
        backgroundColor: isSelected ? const Color(0xFF1E3A8A) : Colors.white,
        side: BorderSide(
          color: isSelected ? const Color(0xFF1E3A8A) : const Color(0xFFCBD5E1),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : const Color(0xFF475569),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isEditMode = widget.laporanLama != null;

    return BlocListener<LaporanBloc, LaporanState>(
      listener: (context, state) {
        if (state is LaporanSuccessState) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                isEditMode
                    ? 'Laporan Berhasil Diperbarui!'
                    : 'Laporan Berhasil Dikirim!',
              ),
              backgroundColor: Colors.green,
            ),
          );
        } else if (state is LaporanErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Gagal: ${state.message}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Color(0xFF1E293B),
              size: 20,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            isEditMode ? 'Ubah Laporan Kehilangan' : 'Buat Laporan Kehilangan',
            style: const TextStyle(
              color: Color(0xFF1E293B),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),

        body: SafeArea(
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Foto Barang',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 10),

                  GestureDetector(
                    onTap: _pickImage,
                    child: _imageFile != null
                        ? Container(
                            height: 180,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              image: DecorationImage(
                                image: FileImage(_imageFile!),
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                        : (_currentImageUrl != null &&
                              _currentImageUrl!.isNotEmpty)
                        ? Container(
                            height: 180,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFFE2E8F0),
                              ),
                              image: DecorationImage(
                                image: NetworkImage(_currentImageUrl!),
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: Stack(
                              children: [
                                Positioned(
                                  bottom: 12,
                                  right: 12,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withAlpha(150),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: const Row(
                                      children: [
                                        Icon(
                                          SolarIconsOutline.pen,
                                          color: Colors.white,
                                          size: 14,
                                        ),
                                        SizedBox(width: 4),
                                        Text(
                                          'Ganti Foto',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : SharedWidgets.uploadPhotoBox(
                            onTap: _pickImage,
                            currentImagePath: _currentImageUrl,
                          ),
                  ),
                  const SizedBox(height: 24),

                  _buildFieldLabel('Nama Barang'),
                  TextFormField(
                    controller: _namaBarangController,
                    validator: (v) =>
                        v!.isEmpty ? 'Nama barang wajib diisi' : null,
                    decoration: SharedWidgets.customInputDecoration(
                      hintText: 'Contoh: Tas Backpack Eiger Hitam',
                    ),
                  ),
                  const SizedBox(height: 18),

                  _buildFieldLabel('Kategori Barang'),
                  DropdownButtonFormField<String>(
                    value: selectedCategory,
                    items: kategoriList
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) => setState(() => selectedCategory = v),
                    validator: (v) =>
                        v == null ? 'Pilih kategori terlebih dahulu' : null,
                    decoration: SharedWidgets.customInputDecoration(
                      hintText: 'Pilih Kategori',
                    ),
                  ),
                  const SizedBox(height: 18),

                  _buildFieldLabel('Lokasi Kejadian Kehilangan'),
                  Row(
                    children: [
                      Expanded(
                        child: _buildToggleButton(
                          'Kereta',
                          lokasiKejadian == 'Kereta',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildToggleButton(
                          'Stasiun',
                          lokasiKejadian == 'Stasiun',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  if (lokasiKejadian == 'Kereta') ...[
                    _buildFieldLabel('Rute Keberangkatan'),
                    TextFormField(
                      controller: _ruteBerangkatController,
                      validator: (v) =>
                          v!.isEmpty ? 'Stasiun berangkat wajib diisi' : null,
                      decoration: SharedWidgets.customInputDecoration(
                        hintText: 'Contoh: Stasiun Gambir',
                      ),
                    ),
                    const SizedBox(height: 18),
                    _buildFieldLabel('Rute Tujuan'),
                    TextFormField(
                      controller: _ruteTujuanController,
                      validator: (v) =>
                          v!.isEmpty ? 'Stasiun tujuan wajib diisi' : null,
                      decoration: SharedWidgets.customInputDecoration(
                        hintText: 'Contoh: Stasiun Bandung',
                      ),
                    ),
                  ] else ...[
                    _buildFieldLabel('Pilih Stasiun Kejadian'),
                    DropdownButtonFormField<String>(
                      value: selectedStation,
                      items: stasiunList
                          .map(
                            (e) => DropdownMenuItem(value: e, child: Text(e)),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => selectedStation = v),
                      validator: (v) =>
                          v == null ? 'Pilih stasiun lokasi kejadian' : null,
                      decoration: SharedWidgets.customInputDecoration(
                        hintText: 'Pilih Stasiun',
                      ),
                    ),
                  ],
                  const SizedBox(height: 18),

                  _buildFieldLabel('Area Spesifik / Posisi Detail'),
                  TextFormField(
                    controller: _areaSpesifikController,
                    validator: (v) =>
                        v!.isEmpty ? 'Posisi detail wajib diisi' : null,
                    decoration: SharedWidgets.customInputDecoration(
                      hintText: 'Contoh: Di bawah kursi nomor 12B Gerbong 3',
                    ),
                  ),
                  const SizedBox(height: 18),

                  _buildFieldLabel('Perkiraan Waktu Kejadian'),
                  TextFormField(
                    controller: _waktuController,
                    readOnly: true,
                    onTap: () => _pickDateTime(context),
                    validator: (v) => v!.isEmpty ? 'Waktu wajib diisi' : null,
                    decoration: SharedWidgets.customInputDecoration(
                      hintText: 'Pilih tanggal dan jam',
                      suffixIcon: const Icon(
                        SolarIconsOutline.calendar,
                        color: Color(0xFF94A3B8),
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  const Divider(
                    height: 32,
                    thickness: 1,
                    color: Color(0xFFF1F5F9),
                  ),
                  const Text(
                    'Data Kontak Pelapor',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E3A8A),
                    ),
                  ),
                  const SizedBox(height: 16),

                  _buildFieldLabel('Nama Lengkap Sesuai ID'),
                  TextFormField(
                    controller: _namaPelaporController,
                    readOnly: true,
                    validator: (v) => v!.isEmpty ? 'Nama pelapor kosong' : null,
                    decoration:
                        SharedWidgets.customInputDecoration(
                          hintText: _isLoadingProfile
                              ? 'Memuat nama...'
                              : 'Nama Lengkap',
                        ).copyWith(
                          suffixIcon: const Icon(
                            SolarIconsOutline.lock,
                            color: Color(0xFF94A3B8),
                            size: 18,
                          ),
                          helperText:
                              '*Ubah melalui menu Pengaturan Profil jika ingin mengganti data.',
                          helperMaxLines: 2,
                          helperStyle: const TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 11,
                          ),
                        ),
                  ),
                  const SizedBox(height: 18),

                  _buildFieldLabel('Nomor WhatsApp (Aktif)'),
                  TextFormField(
                    controller: _whatsappController,
                    readOnly: true,
                    keyboardType: TextInputType.phone,
                    validator: (v) => v!.isEmpty ? 'No WhatsApp kosong' : null,
                    decoration:
                        SharedWidgets.customInputDecoration(
                          hintText: _isLoadingProfile
                              ? 'Memuat nomor...'
                              : 'Nomor WhatsApp',
                        ).copyWith(
                          suffixIcon: const Icon(
                            SolarIconsOutline.lock,
                            color: Color(0xFF94A3B8),
                            size: 18,
                          ),
                          helperText:
                              '*Ubah melalui menu Pengaturan Profil jika ingin mengganti data.',
                          helperMaxLines: 2,
                          helperStyle: const TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 11,
                          ),
                        ),
                  ),
                  const SizedBox(height: 18),

                  _buildFieldLabel('Deskripsi Ciri Fisik Barang Tambahan'),
                  TextFormField(
                    controller: _deskripsiController,
                    maxLines: 4,
                    validator: (v) =>
                        v!.isEmpty ? 'Tuliskan deskripsi fisik barang' : null,
                    decoration: SharedWidgets.customInputDecoration(
                      hintText: 'Contoh: Ada gantungan kunci boneka Minion...',
                    ),
                  ),
                  const SizedBox(height: 32),

                  BlocBuilder<LaporanBloc, LaporanState>(
                    builder: (context, state) {
                      return SharedWidgets.primaryOrangeButton(
                        text: isEditMode ? 'Simpan Perubahan' : 'Kirim Laporan',
                        isLoading:
                            state is LaporanLoadingState || _isLoadingProfile,
                        onPressed: _submitForm,
                      );
                    },
                  ),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
