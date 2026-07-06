import 'dart:io';
import 'package:jejakkai/global_libraries.dart';
import 'package:image_picker/image_picker.dart';
import 'package:jejakkai/routes.dart';

class VerifikasiIdentitasPage extends StatefulWidget {
  final String itemId;
  final String namaLengkapUser;

  const VerifikasiIdentitasPage({
    super.key,
    required this.itemId,
    required this.namaLengkapUser,
  });

  @override
  State<VerifikasiIdentitasPage> createState() =>
      _VerifikasiIdentitasPageState();
}

class _VerifikasiIdentitasPageState extends State<VerifikasiIdentitasPage> {
  final _formKey = GlobalKey<FormState>();

  // Controller input data user
  late final TextEditingController _namaController;
  final TextEditingController _waController = TextEditingController();
  final TextEditingController _nikController = TextEditingController();

  String? _selectedImagePath;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();

    _namaController = TextEditingController(text: widget.namaLengkapUser);
  }

  @override
  void dispose() {
    _namaController.dispose();
    _waController.dispose();
    _nikController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
      );
      if (pickedFile != null) {
        setState(() {
          _selectedImagePath = pickedFile.path;
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Gagal mengambil gambar: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ClaimBloc, ClaimState>(
      listener: (context, state) {
        if (state is SubmitClaimSuccess) {
          final nomorKlaim = IdGeneratorHelper.generateKlaimId();

          Navigator.of(context).pushReplacementNamed(
            AppRoutes.successResult,
            arguments: {'type': SuccessType.klaim, 'generatedId': nomorKlaim},
          );
        } else if (state is ClaimError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: const Color(0xFFD32F2F),
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: MediaQuery.of(context).padding.top + 16,
            bottom: MediaQuery.of(context).padding.bottom + 120,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // =========================================================
                // HEADER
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
                          SolarIconsOutline.arrowLeft,
                          color: Color(0xFF1F2937),
                          size: 18,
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
                  'Bantu kami memverifikasi kepemilikan Anda dengan mengisi formulir di bawah ini.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF64748B),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 28),

                // =========================================================
                // FORM INPUTS
                // =========================================================
                SharedWidgets.titleLabel('Nama Lengkap'),
                _buildTextField(
                  controller: _namaController,
                  hintText: '',
                  enabled: false,
                ),

                const SizedBox(height: 20),

                SharedWidgets.titleLabel('Nomor WhatsApp'),
                _buildTextField(
                  controller: _waController,
                  hintText: '08XXXXXXXXXX',
                  keyboardType: TextInputType.phone,
                ),

                const SizedBox(height: 20),

                SharedWidgets.titleLabel('NIK'),
                _buildTextField(
                  controller: _nikController,
                  hintText: '317XXXXXXXXXXX',
                  keyboardType: TextInputType.number,
                ),

                const SizedBox(height: 20),

                // =========================================================
                // AREA UPLOAD PHOTO BOX
                // =========================================================
                SharedWidgets.titleLabel('Upload Foto Bukti Kepemilikan'),
                SharedWidgets.uploadPhotoBox(
                  currentImagePath: _selectedImagePath,
                  onTap: _pickImage,
                  onDelete: _selectedImagePath != null
                      ? () => setState(() => _selectedImagePath = null)
                      : null,
                ),

                const SizedBox(height: 10),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 2.0),
                      child: Icon(
                        SolarIconsOutline.infoCircle,
                        size: 14,
                        color: Color(0xFF94A3B8),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'Silakan lampirkan foto bukti pendukung barang tersebut (misal: foto Anda bersama barang tersebut sebelum hilang, invoice pembelian, atau struk terkait) untuk mempercepat verifikasi petugas.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                          height: 1.3,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                // =========================================================
                // TOMBOL SUBMIT
                // =========================================================
                BlocBuilder<ClaimBloc, ClaimState>(
                  builder: (context, state) {
                    final bool isLoading = state is ClaimLoading;

                    return SharedWidgets.primaryOrangeButton(
                      text: 'SUBMIT KLAIM',
                      isLoading: isLoading,
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          if (_selectedImagePath == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Silakan unggah foto bukti kepemilikan terlebih dahulu!',
                                ),
                                backgroundColor: Colors.amber,
                              ),
                            );
                            return;
                          }

                          context.read<ClaimBloc>().add(
                            SubmitClaimEvent(
                              itemId: widget.itemId,
                              nikKlaim: _nikController.text.trim(),
                              noHpKlaim: _waController.text.trim(),
                              fotoBukti: File(_selectedImagePath!),
                            ),
                          );
                        }
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
    bool enabled = true,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      enabled: enabled,
      style: TextStyle(
        fontSize: 14,
        color: enabled ? const Color(0xFF1E293B) : const Color(0xFF64748B),
      ),
      decoration: SharedWidgets.customInputDecoration(hintText: hintText).copyWith(
        // 🟢 Timpa fillColor jika field dinonaktifkan supaya visualnya jelas berbeda
        fillColor: enabled ? Colors.white : const Color(0xFFF1F5F9),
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
