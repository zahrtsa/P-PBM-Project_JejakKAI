import 'package:flutter/material.dart';
import '../../../../constants/app_colors.dart';
import '../../../../constants/app_images.dart';
import '../../../../core/utils/shared_widgets.dart';
import '../controller/auth_controller.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final AuthController _authController = AuthController();

  bool _isPasswordObscured = true;
  String _selectedRole =
      'penumpang'; // Bernilai 'penumpang' atau 'petugas' sesuai pilihan tombol UI
  bool _isLoading = false;

  void _handleLogin() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email dan Password tidak boleh kosong')),
      );
      return;
    }

    setState(() => _isLoading = true);

    // Memanggil fungsi login dengan menyertakan parameter selectedRole yang dipilih user
    await _authController.login(
      context: context,
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
      selectedRole: _selectedRole, // <--- Mengirim status peran aktif di UI
    );

    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),

              // --- SECTION 1: LOGO DARK WITH ROUNDED BORDER & TITLE ---
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      AppImages.logoKAIDark,
                      height: 64,
                      width: 64,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            // PERBAIKAN DI SINI: Memperbaiki typo typo withOpcaity menjadi dengan opacity konvensional (.withValues) atau opacity aman tanpa const
                            color: AppColors.primaryBlue.withAlpha(
                              26,
                            ), // Menggunakan .withAlpha untuk keandalan warna const
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.train,
                            size: 40,
                            color: AppColors.primaryBlue,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 4),
                        Text(
                          'Selamat Datang',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryBlue,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Masukan Email dan Password',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.textGray,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 36),

              // --- SECTION 2: PILIHAN PERAN CONTAINER ---
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.borderGray.withAlpha(
                      128,
                    ), // Amandemen penulisan opasitas
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      'Pilih Berdasarkan Peran Anda !',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        // Peran: Penumpang
                        Expanded(
                          child: GestureDetector(
                            onTap: () =>
                                setState(() => _selectedRole = 'penumpang'),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              height: 80,
                              decoration: BoxDecoration(
                                color: _selectedRole == 'penumpang'
                                    ? const Color(0xFFFFF5F2)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: _selectedRole == 'penumpang'
                                      ? AppColors.primaryOrange
                                      : AppColors.borderGray,
                                  width: 1.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: _selectedRole == 'penumpang'
                                        ? AppColors.primaryOrange.withAlpha(26)
                                        : Colors.black.withAlpha(8),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.person_outline_rounded,
                                    size: 26,
                                    color: AppColors.primaryBlue,
                                  ),
                                  SizedBox(height: 6),
                                  Text(
                                    'Penumpang',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primaryBlue,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),

                        // Peran: Petugas
                        Expanded(
                          child: GestureDetector(
                            onTap: () =>
                                setState(() => _selectedRole = 'petugas'),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              height: 80,
                              decoration: BoxDecoration(
                                color: _selectedRole == 'petugas'
                                    ? const Color(0xFFFFF5F2)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: _selectedRole == 'petugas'
                                      ? AppColors.primaryOrange
                                      : AppColors.borderGray,
                                  width: 1.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: _selectedRole == 'petugas'
                                        ? AppColors.primaryOrange.withAlpha(26)
                                        : Colors.black.withAlpha(8),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.people_outline_rounded,
                                    size: 26,
                                    color: AppColors.primaryBlue,
                                  ),
                                  SizedBox(height: 6),
                                  Text(
                                    'Petugas',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primaryBlue,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // --- SECTION 3: FORM INPUT EMAIL ---
              const Text(
                'Email',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryBlue,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                // SESUAI PERMINTAAN: Diubah menjadi hitam pekat saat mengetik
                style: const TextStyle(color: AppColors.textDark, fontSize: 16),
                decoration: SharedWidgets.customInputDecoration(
                  hintText: 'contoh@gmail.com',
                ),
              ),
              const SizedBox(height: 20),

              // --- SECTION 4: FORM INPUT PASSWORD ---
              const Text(
                'Password',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryBlue,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _passwordController,
                obscureText: _isPasswordObscured,
                // SESUAI PERMINTAAN: Diubah menjadi hitam pekat saat mengetik
                style: const TextStyle(color: AppColors.textDark, fontSize: 16),
                decoration: SharedWidgets.customInputDecoration(
                  hintText: '********',
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordObscured
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: AppColors.textGray,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordObscured = !_isPasswordObscured;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 35),

              // --- SECTION 5: TOMBOL LOGIN (MENGGUNAKAN SHARED WIDGETS) ---
              SharedWidgets.primaryOrangeButton(
                text: 'LOGIN',
                isLoading: _isLoading,
                onPressed: _handleLogin,
              ),
              const SizedBox(height: 24),

              // --- SECTION 6: LINK DAFTAR ---
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Belum Punya Akun ? ',
                      style: TextStyle(color: AppColors.textDark, fontSize: 14),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/register');
                      },
                      child: const Text(
                        'Daftar',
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
    );
  }
}
