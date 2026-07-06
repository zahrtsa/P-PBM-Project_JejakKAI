import 'package:jejakkai/global_libraries.dart';

class TambahBarangPage extends StatefulWidget {
  const TambahBarangPage({super.key});

  @override
  State<TambahBarangPage> createState() => _TambahBarangPageState();
}

class _TambahBarangPageState extends State<TambahBarangPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _deskripsiController = TextEditingController();
  final TextEditingController _lokasiController = TextEditingController();
  final TextEditingController _lokasiPenyimpananController =
      TextEditingController();
  final TextEditingController _tanggalController = TextEditingController();

  String? _selectedKategori;
  String? _currentImageUrl;
  String? _localImagePath;

  bool _isEditMode = false;
  dynamic _barangData;

  final List<String> _listKategori = [
    'Elektronik',
    'Dokumen',
    'Pakaian',
    'Tas & Dompet',
    'Lainnya',
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args = ModalRoute.of(context)?.settings.arguments;
    if (args != null && !_isEditMode) {
      _isEditMode = true;
      _barangData = args;

      _titleController.text = _barangData.title ?? '';
      _deskripsiController.text = _barangData.description ?? '';
      _lokasiController.text = _barangData.location ?? '';
      _lokasiPenyimpananController.text = _barangData.storage ?? '';
      _tanggalController.text = _barangData.time ?? '';
      _currentImageUrl = _barangData.imageUrl;

      if (_listKategori.contains(_barangData.category)) {
        _selectedKategori = _barangData.category;
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _deskripsiController.dispose();
    _lokasiController.dispose();
    _lokasiPenyimpananController.dispose();
    _tanggalController.dispose();
    super.dispose();
  }

  // Fungsi Pembantu DatePicker
  Future<void> _pilihTanggal(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2101),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primaryOrange,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _tanggalController.text = "${picked.toLocal()}".split(' ')[0];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        title: Text(
          _isEditMode ? 'Edit Barang Temuan' : 'Tambah Barang Temuan',
          style: const TextStyle(
            color: Color(0xFF1E6AFB),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // SLOT 1: FOTO BARANG (Menggunakan SharedWidgets)
              SharedWidgets.titleLabel('Foto Barang'),
              SharedWidgets.uploadPhotoBox(
                currentImagePath: _localImagePath,
                imageUrl: _currentImageUrl,
                onTap: () {},
                onDelete: () {
                  setState(() {
                    _localImagePath = null;
                    _currentImageUrl = null;
                  });
                },
              ),
              const SizedBox(height: 20),

              // SLOT 2: NAMA BARANG
              SharedWidgets.titleLabel('Nama Barang'),
              TextFormField(
                controller: _titleController,
                decoration: SharedWidgets.customInputDecoration(
                  hintText: 'Contoh: Dompet Kulit Hitam',
                ),
                validator: (val) => val == null || val.isEmpty
                    ? 'Nama barang wajib diisi'
                    : null,
              ),
              const SizedBox(height: 20),

              // SLOT 3: KATEGORI BARANG
              SharedWidgets.titleLabel('Kategori Barang'),
              DropdownButtonFormField<String>(
                value: _selectedKategori,
                items: _listKategori.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value, style: const TextStyle(fontSize: 14)),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    _selectedKategori = newValue;
                  });
                },
                decoration: SharedWidgets.customInputDecoration(
                  hintText: 'Pilih Kategori',
                ),
                validator: (val) =>
                    val == null ? 'Pilih kategori barang' : null,
              ),
              const SizedBox(height: 20),

              // SLOT 4: LOKASI DITEMUKAN
              SharedWidgets.titleLabel('Lokasi Ditemukan'),
              TextFormField(
                controller: _lokasiController,
                decoration: SharedWidgets.customInputDecoration(
                  hintText: 'Contoh: Peron 3 Stasiun Gambir',
                ),
                validator: (val) =>
                    val == null || val.isEmpty ? 'Lokasi wajib diisi' : null,
              ),
              const SizedBox(height: 20),

              // SLOT BARU: LOKASI PENYIMPANAN
              SharedWidgets.titleLabel('Lokasi Penyimpanan'),
              TextFormField(
                controller: _lokasiPenyimpananController,
                decoration: SharedWidgets.customInputDecoration(
                  hintText: 'Contoh: Lemari Lost & Found Pos Polsuska',
                ),
                validator: (val) => val == null || val.isEmpty
                    ? 'Lokasi penyimpanan wajib diisi'
                    : null,
              ),
              const SizedBox(height: 20),

              // SLOT 5: TANGGAL PENEMUAN
              SharedWidgets.titleLabel('Tanggal Ditemukan'),
              TextFormField(
                controller: _tanggalController,
                readOnly: true,
                onTap: () => _pilihTanggal(context),
                decoration: SharedWidgets.customInputDecoration(
                  hintText: 'Pilih Tanggal',
                  suffixIcon: const Icon(
                    Icons.calendar_month_rounded,
                    color: Color(0xFF94A3B8),
                  ),
                ),
                validator: (val) =>
                    val == null || val.isEmpty ? 'Tanggal wajib diisi' : null,
              ),
              const SizedBox(height: 20),

              // SLOT 6: DESKRIPSI DETAIL BARANG
              SharedWidgets.titleLabel('Deskripsi Detail'),
              TextFormField(
                controller: _deskripsiController,
                maxLines: 3,
                decoration: SharedWidgets.customInputDecoration(
                  hintText:
                      'Contoh: Ada kartu identitas atas nama Budi, kondisi mulus...',
                ),
              ),
              const SizedBox(height: 36),

              // TOMBOL KIRIM DATA (Menggunakan SharedWidgets button oranye)
              SharedWidgets.primaryOrangeButton(
                text: _isEditMode ? 'Simpan Perubahan' : 'Simpan Barang Temuan',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    if (_isEditMode) {
                      final Map<String, dynamic> dataUpdate = {
                        'title': _titleController.text,
                        'category': _selectedKategori!,
                        'location': _lokasiController.text,
                        'storage': _lokasiPenyimpananController
                            .text, // Menggunakan key 'storage'
                        'description': _deskripsiController.text,
                        'time': _tanggalController.text,
                      };

                      context.read<BarangBloc>().add(
                        EditBarangTemuanEvent(_barangData.id, dataUpdate),
                      );
                    } else {
                      // 🔴 EVENT TAMBAH DATA BARU
                      context.read<BarangBloc>().add(
                        TambahBarangTemuanEvent(
                          title: _titleController.text,
                          category: _selectedKategori!,
                          location: _lokasiController.text,
                          lokasiPenyimpanan: _lokasiPenyimpananController.text,
                          ruteBerangkat: '',
                          ruteTujuan: '',
                          description: _deskripsiController.text,
                          localImagePath: _localImagePath ?? '',
                        ),
                      );
                    }
                    Navigator.pop(context);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
