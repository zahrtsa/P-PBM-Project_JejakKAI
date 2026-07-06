import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:jejakkai/global_libraries.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final SupabaseClient _supabase = Supabase.instance.client;
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _noHpController = TextEditingController();
  final TextEditingController _nikController = TextEditingController();

  bool _isLoading = true;
  bool _isSaving = false;
  String _role = 'penumpang';

  // State manajemen foto
  String? _fotoUrl;
  File? _imageFile;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadCurrentUserData();
  }

  @override
  void dispose() {
    _namaController.dispose();
    _noHpController.dispose();
    _nikController.dispose();
    super.dispose();
  }

  Future<void> _loadCurrentUserData() async {
    try {
      final user = _supabase.auth.currentUser;
      if (user != null) {
        final data = await _supabase
            .from('profiles')
            .select()
            .eq('id', user.id)
            .single();

        setState(() {
          _namaController.text = data['nama_lengkap'] ?? '';
          _noHpController.text = data['no_hp'] ?? '';
          _nikController.text = data['nik'] ?? '';
          _role = data['role'] ?? 'penumpang';
          _fotoUrl = data['foto_url'];
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      _showSnackBar('Gagal memuat data profil: $e', Colors.red);
    }
  }

  Future<void> _pickAndUploadImage() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
      );

      if (pickedFile == null) return;

      setState(() {
        _imageFile = File(pickedFile.path);
        _isSaving = true;
      });

      final user = _supabase.auth.currentUser;
      if (user == null) return;

      final String fileName =
          '${user.id}_${DateTime.now().millisecondsSinceEpoch}.jpg';

      await _supabase.storage
          .from('foto_profil')
          .upload(
            fileName,
            _imageFile!,
            fileOptions: const FileOptions(cacheControl: '3600', upsert: true),
          );

      final String publicUrl = _supabase.storage
          .from('foto_profil')
          .getPublicUrl(fileName);

      await _supabase
          .from('profiles')
          .update({'foto_url': publicUrl})
          .eq('id', user.id);

      setState(() {
        _fotoUrl = publicUrl;
        _isSaving = false;
      });

      _showSnackBar('Foto profil berhasil diubah!', Colors.green);
    } catch (e) {
      setState(() {
        _isSaving = false;
      });
      _showSnackBar('Gagal mengunggah foto: $e', Colors.red);
    }
  }

  Future<void> _deleteProfileImage() async {
    final bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Foto Profil'),
        content: const Text(
          'Apakah Anda yakin ingin menghapus foto profil saat ini?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    setState(() {
      _isSaving = true;
    });

    try {
      final user = _supabase.auth.currentUser;
      if (user == null) return;

      // Hapus file dari Cloud Storage jika URL valid
      if (_fotoUrl != null && _fotoUrl!.contains('foto_profil/')) {
        final Uri uri = Uri.parse(_fotoUrl!);
        final String fileName = uri.pathSegments.last;

        await _supabase.storage.from('foto_profil').remove([fileName]);
      }

      await _supabase
          .from('profiles')
          .update({'foto_url': null})
          .eq('id', user.id);

      setState(() {
        _imageFile = null;
        _fotoUrl = null;
        _isSaving = false;
      });

      _showSnackBar('Foto profil berhasil dihapus!', Colors.green);
    } catch (e) {
      setState(() {
        _isSaving = false;
      });
      _showSnackBar('Gagal menghapus foto: $e', Colors.red);
    }
  }

  Future<void> _saveProfileChanges() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true;
    });

    try {
      final user = _supabase.auth.currentUser;
      if (user != null) {
        await _supabase
            .from('profiles')
            .update({
              'nama_lengkap': _namaController.text.trim(),
              'no_hp': _noHpController.text.trim(),
              'nik': _role.toLowerCase() == 'petugas'
                  ? null
                  : _nikController.text.trim(),
            })
            .eq('id', user.id);

        _showSnackBar('Profil berhasil diperbarui!', Colors.green);
        if (mounted) Navigator.pop(context, true);
      }
    } catch (e) {
      _showSnackBar('Gagal menyimpan perubahan: $e', Colors.red);
    } finally {
      setState(() {
        _isSaving = false;
      });
    }
  }

  void _showSnackBar(String message, Color bgColor) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: bgColor,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isPetugas = _role.toLowerCase() == 'petugas';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.textDark,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Ubah Profil',
          style: TextStyle(
            color: AppColors.textDark,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.primaryBlue),
            )
          : GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 16),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildFieldHeader('Upload Foto'),
                          const SizedBox(height: 4),
                          SharedWidgets.uploadPhotoBox(
                            onTap: _isSaving ? () {} : _pickAndUploadImage,
                            onDelete: _isSaving ? () {} : _deleteProfileImage,
                            currentImagePath: _imageFile?.path,
                            imageUrl: _fotoUrl,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // --- FORM INPUT UTAMA ---
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Field Nama Lengkap
                            _buildFieldHeader('Nama Lengkap'),
                            _buildTextField(
                              controller: _namaController,
                              hint: 'Masukkan nama lengkap Anda',
                              icon: Icons.person_outline_rounded,
                              validator: (value) =>
                                  (value == null || value.trim().isEmpty)
                                  ? 'Nama wajib diisi'
                                  : null,
                            ),
                            const SizedBox(height: 18),

                            // Field Nomor Handphone
                            _buildFieldHeader('Nomor Handphone'),
                            _buildTextField(
                              controller: _noHpController,
                              hint: 'Contoh: 081234567xxx',
                              icon: Icons.phone_android_rounded,
                              keyboardType: TextInputType.phone,
                              validator: (value) =>
                                  (value == null || value.trim().length < 10)
                                  ? 'Nomor tidak valid'
                                  : null,
                            ),
                            const SizedBox(height: 18),

                            // Field NIK / Unit Kerja
                            if (!isPetugas) ...[
                              _buildFieldHeader(
                                'Nomor Induk Kependudukan (NIK)',
                              ),
                              _buildTextField(
                                controller: _nikController,
                                hint: 'Masukkan 16 digit NIK sesuai KTP',
                                icon: Icons.badge_outlined,
                                keyboardType: TextInputType.number,
                                maxLength: 16,
                                validator: (value) =>
                                    (value == null || value.trim().length != 16)
                                    ? 'NIK harus 16 digit'
                                    : null,
                              ),
                            ] else ...[
                              _buildFieldHeader('Unit Kerja Operasional'),
                              _buildDisabledField(
                                value:
                                    'Stasiun Gambir (GMR) - Daerah Operasi 1 Jakarta',
                                icon: Icons.corporate_fare_rounded,
                              ),
                            ],

                            const SizedBox(height: 32),

                            // Tombol Simpan Perubahan
                            SizedBox(
                              width: double.infinity,
                              height: 54,
                              child: ElevatedButton(
                                onPressed: _isSaving
                                    ? null
                                    : _saveProfileChanges,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primaryBlue,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child: _isSaving
                                    ? const SizedBox(
                                        height: 24,
                                        width: 24,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2.5,
                                        ),
                                      )
                                    : const Text(
                                        'SIMPAN PERUBAHAN',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                              ),
                            ),
                            const SizedBox(height: 40),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildFieldHeader(String label) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: AppColors.textDark,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int? maxLength,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLength: maxLength,
      validator: validator,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: AppColors.textDark,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 14, color: AppColors.textGray),
        prefixIcon: Icon(
          icon,
          color: AppColors.primaryBlue.withOpacity(0.7),
          size: 22,
        ),
        filled: true,
        fillColor: Colors.white,
        counterText: '',
        contentPadding: const EdgeInsets.all(16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: Colors.black.withOpacity(0.05),
            width: 1.5,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color: Colors.black.withOpacity(0.05),
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: AppColors.primaryBlue,
            width: 1.5,
          ),
        ),
      ),
    );
  }

  Widget _buildDisabledField({required String value, required IconData icon}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(0.05), width: 1.5),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey.shade500, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
