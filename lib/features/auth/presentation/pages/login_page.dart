import 'package:flutter/material.dart';
import 'package:jejakkai/global_libraries.dart';
import 'package:jejakkai/routes.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isPasswordObscured = true;
  String _selectedRole = 'penumpang';

  String? _emailErrorText;
  String? _passwordErrorText;

  void _handleLogin() {
    setState(() {
      _emailErrorText = null;
      _passwordErrorText = null;
    });

    if (_emailController.text.isEmpty) {
      setState(() => _emailErrorText = 'Email tidak boleh kosong');
      return;
    }
    if (_passwordController.text.isEmpty) {
      setState(() => _passwordErrorText = 'Password tidak boleh kosong');
      return;
    }

    context.read<AuthBloc>().add(
      AuthLoginPressed(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
        selectedRole: _selectedRole,
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (blocContext, state) {
        print("DEBUG LOGIN STATE: $state");

        if (state is AuthLoginSuccess) {
          print("DEBUG: Login Berhasil! Peran User: ${state.user.role}");

          if (state.user.role.toLowerCase() == 'petugas') {
            Navigator.pushReplacementNamed(
              context,
              AppRoutes.mainLayoutPetugas,
            );
          } else {
            Navigator.pushReplacementNamed(
              context,
              AppRoutes.mainLayoutPenumpang,
            );
          }
        } else if (state is AuthFailure) {
          print("DEBUG: Login Gagal! Alasan: ${state.message}");

          final errorMsg = state.message.toLowerCase();

          setState(() {
            if (errorMsg.contains('email') ||
                errorMsg.contains('user not found') ||
                errorMsg.contains('invalid credential') ||
                errorMsg.contains('invalid login credentials')) {
              _emailErrorText = state.message;
              _passwordErrorText = null;
            } else if (errorMsg.contains('password') ||
                errorMsg.contains('wrong password') ||
                errorMsg.contains('invalid password')) {
              _passwordErrorText = state.message;
              _emailErrorText = null;
            } else {
              _passwordErrorText = state.message;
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
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),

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
                                  color: AppColors.primaryBlue.withAlpha(26),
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

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.borderGray.withAlpha(128),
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
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => setState(
                                    () => _selectedRole = 'penumpang',
                                  ),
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
                                              ? AppColors.primaryOrange
                                                    .withAlpha(26)
                                              : Colors.black.withAlpha(8),
                                          blurRadius: 8,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: const Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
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
                                              ? AppColors.primaryOrange
                                                    .withAlpha(26)
                                              : Colors.black.withAlpha(8),
                                          blurRadius: 8,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: const Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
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
                    const SizedBox(height: 20),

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
                      style: const TextStyle(
                        color: AppColors.textDark,
                        fontSize: 16,
                      ),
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
                      ).copyWith(errorText: _passwordErrorText),
                      onChanged: (_) {
                        if (_passwordErrorText != null) {
                          setState(() => _passwordErrorText = null);
                        }
                      },
                    ),
                    const SizedBox(height: 35),

                    SharedWidgets.primaryOrangeButton(
                      text: 'LOGIN',
                      isLoading: isLoading,
                      onPressed: _handleLogin,
                    ),
                    const SizedBox(height: 24),

                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Belum Punya Akun ? ',
                            style: TextStyle(
                              color: AppColors.textDark,
                              fontSize: 14,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, AppRoutes.register);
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
        },
      ),
    );
  }
}
