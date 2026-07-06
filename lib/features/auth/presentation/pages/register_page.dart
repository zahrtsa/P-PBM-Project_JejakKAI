import 'package:flutter/material.dart';
import 'package:jejakkai/global_libraries.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isPasswordObscured = true;
  final String _selectedRole = 'penumpang';

  String? _namaErrorText;
  String? _emailErrorText;
  String? _passwordErrorText;

  void _handleRegister() {
    final String nama = _namaController.text.trim();
    final String email = _emailController.text.trim();
    final String password = _passwordController.text.trim();

    // Reset error state
    setState(() {
      _namaErrorText = null;
      _emailErrorText = null;
      _passwordErrorText = null;
    });

    // Validasi lokal sebelum kirim ke BLoC
    if (nama.isEmpty) {
      setState(() => _namaErrorText = 'Nama Lengkap tidak boleh kosong');
      return;
    }
    if (email.isEmpty) {
      setState(() => _emailErrorText = 'Email tidak boleh kosong');
      return;
    }
    if (password.isEmpty) {
      setState(() => _passwordErrorText = 'Password tidak boleh kosong');
      return;
    }
    if (password.length < 6) {
      setState(() => _passwordErrorText = 'Password minimal harus 6 karakter!');
      return;
    }

    context.read<AuthBloc>().add(
      AuthRegisterPressed(
        namaLengkap: nama,
        email: email,
        password: password,
        role: _selectedRole,
      ),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primaryOrange.withAlpha(26),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.primaryOrange,
                  size: 60,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Registrasi Berhasil!',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryBlue,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Akun Anda telah terdaftar. Silahkan masuk menggunakan akun yang telah dibuat.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: AppColors.textGray),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryBlue,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context); // Tutup Dialog
                    Navigator.pop(context); // Kembali ke halaman Login
                  },
                  child: const Text(
                    'MASUK SEKARANG',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthRegisterSuccess) {
          _showSuccessDialog();
        } else if (state is AuthFailure) {
          print("DEBUG: Register Gagal! Alasan: ${state.message}");

          final errorMsg = state.message.toLowerCase();

          setState(() {
            // Memisahkan error dari Supabase ke kolom pendaftaran yang sesuai
            if (errorMsg.contains('email') ||
                errorMsg.contains('already registered') ||
                errorMsg.contains('already exists')) {
              _emailErrorText = state.message;
            } else if (errorMsg.contains('password')) {
              _passwordErrorText = state.message;
            } else if (errorMsg.contains('name') || errorMsg.contains('nama')) {
              _namaErrorText = state.message;
            } else {
              _passwordErrorText = state.message; // Fallback umum
            }
          });
        }
      },
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          final isLoading = state is AuthLoading;

          return Scaffold(
            backgroundColor: Colors.white,
            body: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),

                      // --- LOGO KAI VERSI DARK WITH ROUNDED BORDER ---
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.asset(
                                AppImages.logoKAIDark,
                                height: 70,
                                width: 70,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 16),
                            const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Buat Akun Anda',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primaryBlue,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Silahkan Isi Formulir Dibawah',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.textGray,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),

                      // --- FIELD 1: NAMA LENGKAP ---
                      const Text(
                        'Nama Lengkap',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryBlue,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _namaController,
                        keyboardType: TextInputType.name,
                        style: const TextStyle(
                          color: AppColors.textDark,
                          fontSize: 16,
                        ),
                        decoration: SharedWidgets.customInputDecoration(
                          hintText: 'contoh : Ray Wicaksara',
                        ).copyWith(errorText: _namaErrorText),
                        onChanged: (_) {
                          if (_namaErrorText != null) {
                            setState(() => _namaErrorText = null);
                          }
                        },
                      ),
                      const SizedBox(height: 18),

                      // --- FIELD 2: EMAIL ---
                      const Text(
                        'Email',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryBlue,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        style: const TextStyle(
                          color: AppColors.textDark,
                          fontSize: 16,
                        ),
                        decoration: SharedWidgets.customInputDecoration(
                          hintText: 'contoh@gmail.com',
                        ).copyWith(errorText: _emailErrorText),
                        onChanged: (_) {
                          if (_emailErrorText != null) {
                            setState(() => _emailErrorText = null);
                          }
                        },
                      ),
                      const SizedBox(height: 18),

                      // --- FIELD 3: PASSWORD ---
                      const Text(
                        'Password',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryBlue,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _passwordController,
                        obscureText: _isPasswordObscured,
                        style: const TextStyle(
                          color: AppColors.textDark,
                          fontSize: 16,
                        ),
                        decoration: SharedWidgets.customInputDecoration(
                          hintText: '********',
                          suffixIcon: IconButton(
                            icon: Icon(
                              _isPasswordObscured
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: AppColors.textGray,
                            ),
                            onPressed: () {
                              setState(() {
                                _isPasswordObscured = !_isPasswordObscured;
                              });
                            },
                          ),
                        ).copyWith(errorText: _passwordErrorText),
                        onChanged: (_) {
                          if (_passwordErrorText != null) {
                            setState(() => _passwordErrorText = null);
                          }
                        },
                      ),
                      const SizedBox(height: 32),

                      // --- TOMBOL DAFTAR ---
                      SharedWidgets.primaryOrangeButton(
                        text: 'DAFTAR AKUN',
                        isLoading: isLoading,
                        onPressed: _handleRegister,
                      ),
                      const SizedBox(height: 24),

                      // --- LINK KEMBALI KE LOGIN ---
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Sudah Punya Akun ? ',
                              style: TextStyle(
                                color: AppColors.textGray,
                                fontSize: 14,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: const Text(
                                'Masuk',
                                style: TextStyle(
                                  color: AppColors.primaryBlue,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
