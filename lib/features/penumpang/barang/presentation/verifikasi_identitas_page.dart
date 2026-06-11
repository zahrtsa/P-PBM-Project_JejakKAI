import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart'; // Ditambahkan agar icon Solar terbaca
import '../../../../constants/app_colors.dart';
import '../../../../core/utils/shared_widgets.dart'; // Path SharedWidgets kamu
import '../../dashboard/presentation/main_layout_penumpang.dart';

class VerifikasiIdentitasPage extends StatefulWidget {
  const VerifikasiIdentitasPage({super.key});

  @override
  State<VerifikasiIdentitasPage> createState() =>
      _VerifikasiIdentitasPageState();
}

class _VerifikasiIdentitasPageState extends State<VerifikasiIdentitasPage> {
  final _formKey = GlobalKey<FormState>();

  // Controller untuk menangkap input data dari user
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _waController = TextEditingController();
  final TextEditingController _nikController = TextEditingController();

  // Variabel untuk menampung path foto jika nanti diintegrasikan dengan Image Picker
  String? _selectedImagePath;

  @override
  void dispose() {
    _namaController.dispose();
    _waController.dispose();
    _nikController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        padding: EdgeInsets.only(
          left: 24,
          right: 24,
          top: MediaQuery.of(context).padding.top + 16,
          bottom:
              MediaQuery.of(context).padding.bottom +
              120, // Space untuk navbar melayang
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // =========================================================
              // HEADER (Tombol Kembali & Judul Halaman)
              // =========================================================
              Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    borderRadius: BorderRadius.circular(50),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(
                        color: Color(0xFFF3F4F6),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Color(0xFF1F2937),
                        size: 16,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Text(
                    'Verifikasi Identitas',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              const Text(
                'Bantu kami memverifikasi kepemilikan Anda dengan mengisi formulir di bawah ini',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF64748B),
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 28),

              // =========================================================
              // INPUT FIELD: NAMA LENGKAP
              // =========================================================
              _buildFormLabel('Nama Lengkap'),
              const SizedBox(height: 8),
              _buildTextField(
                controller: _namaController,
                hintText: 'contoh : Ray Wicaksara',
              ),

              const SizedBox(height: 20),

              // =========================================================
              // INPUT FIELD: NOMOR WHATSAPP
              // =========================================================
              _buildFormLabel('Nomor WhatsApp'),
              const SizedBox(height: 8),
              _buildTextField(
                controller: _waController,
                hintText: '08XXXXXXXXXX',
                keyboardType: TextInputType.phone,
              ),

              const SizedBox(height: 20),

              // =========================================================
              // INPUT FIELD: NIK
              // =========================================================
              _buildFormLabel('NIK'),
              const SizedBox(height: 8),
              _buildTextField(
                controller: _nikController,
                hintText: '317XXXXXXXXXXX',
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 20),

              // =========================================================
              // PERBAIKAN: SEKARANG MENGGUNAKAN uploadPhotoBox DARI SharedWidgets
              // =========================================================
              _buildFormLabel('Upload Foto'),
              const SizedBox(height: 8),
              SharedWidgets.uploadPhotoBox(
                currentImagePath: _selectedImagePath,
                onTap: () {
                  // Jalankan fungsi image picker kamu di sini
                  // Contoh test ganti state:
                  // setState(() { _selectedImagePath = 'path_foto_kamu'; });
                },
              ),

              const SizedBox(height: 10),

              // KETERANGAN WARNING DI BAWAH AREA UPLOAD
              const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 1.0),
                    child: Icon(
                      Icons.info_outline,
                      size: 14,
                      color: Color(0xFF94A3B8),
                    ),
                  ),
                  SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Silahkan upload foto barang yang anda miliki',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFF94A3B8),
                        height: 1.2,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // =========================================================
              // TOMBOL UTAMA
              // =========================================================
              SharedWidgets.primaryOrangeButton(
                text: 'SUBMIT',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // Aksi eksekusi kirim formulir klaim barang
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Label Form Input
  Widget _buildFormLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Color(0xFF1E3A8A),
      ),
    );
  }

  // Desain TextField Kustom
  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(fontSize: 14, color: Color(0xFF1E293B)),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Color(0xFFCBD5E1), fontSize: 13),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0), width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF2563EB), width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Bagian ini wajib diisi';
        }
        return null;
      },
    );
  }
}
