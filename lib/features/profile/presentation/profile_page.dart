import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'dart:ui';

import '../../../constants/app_colors.dart';
import '../../../constants/app_images.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final SupabaseClient _supabase = Supabase.instance.client;

  Map<String, dynamic>? _userProfile;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchUserProfile();
  }

  // =========================================================
  // FETCH PROFILE
  // =========================================================
  Future<void> _fetchUserProfile() async {
    try {
      final user = _supabase.auth.currentUser;

      if (user != null) {
        final data = await _supabase
            .from('profiles')
            .select()
            .eq('id', user.id)
            .single();

        setState(() {
          _userProfile = data;
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text('Gagal mengambil data profil: $e'),
          ),
        );
      }
    }
  }

  // =========================================================
  // GET INITIALS
  // =========================================================
  String _getInitials(String name) {
    List<String> names = name.trim().split(" ");
    String initials = "";
    int numWords = names.length >= 2 ? 2 : names.length;

    for (var i = 0; i < numWords; i++) {
      if (names[i].isNotEmpty) {
        initials += names[i][0];
      }
    }
    return initials.toUpperCase();
  }

  // =========================================================
  // LOGOUT
  // =========================================================
  Future<void> _handleLogout() async {
    try {
      await _supabase.auth.signOut();

      if (mounted) {
        Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Gagal logout: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: Color(0xFFF4F7FC),
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primaryBlue),
        ),
      );
    }

    // =========================================================
    // DATA
    // =========================================================
    final String nama = _userProfile?['nama_lengkap'] ?? 'Pengguna JejakKAI';
    final String email = _userProfile?['email'] ?? 'tidak_ada_email@gmail.com';
    final String role = _userProfile?['role'] ?? 'penumpang';
    final String? fotoUrl = _userProfile?['foto_url'];
    final String noHp = _userProfile?['no_hp'] ?? 'Belum ditambahkan';
    final String nik = _userProfile?['nik'] ?? 'Belum diverifikasi';

    final bool isPetugas = role.toLowerCase() == 'petugas';

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC),
      body: SafeArea(
        top:
            false, // Membuat foto profile bleed/menembus batas atas status bar agar estetik
        child: ScrollConfiguration(
          behavior: const MaterialScrollBehavior().copyWith(overscroll: false),
          child: CustomScrollView(
            physics: const ClampingScrollPhysics(),
            slivers: [
              // =====================================================
              // HEADER (PREMIUM WHITE GLASSMORPHISM LAYOUT)
              // =====================================================
              SliverToBoxAdapter(
                child: Stack(
                  children: [
                    // 1. FOTO PROFILE UTAMA SEBAGAI BACKGROUND CONTAINER
                    Container(
                      height: 440,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: (fotoUrl != null && fotoUrl.isNotEmpty)
                              ? NetworkImage(fotoUrl)
                              : const AssetImage(AppImages.defaultProfile)
                                    as ImageProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                      // Tampilan placeholder berupa inisial jika foto belum ada dari db Supabase
                      child: (fotoUrl == null || fotoUrl.isEmpty)
                          ? Container(
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Color(0xFF1B45B4),
                                    Color(0xFF376BFF),
                                  ],
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  _getInitials(nama),
                                  style: TextStyle(
                                    fontSize: 84,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white.withOpacity(0.15),
                                    letterSpacing: 4,
                                  ),
                                ),
                              ),
                            )
                          : null,
                    ),

                    // 2. LAYER GRADASI HALUS (Menyatukan ujung bawah gambar dengan background Scaffold)
                    Positioned.fill(
                      child: Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black12,
                              Colors.black26,
                              Color(
                                0xFFF4F7FC,
                              ), // Menyatu sempurna ke warna dasar aplikasi
                            ],
                            stops: [0.0, 0.5, 0.75, 1.0],
                          ),
                        ),
                      ),
                    ),

                    // 3. FLOATING WHITE GLASS CARD (Sleek, Bersih, Tanpa Warna Hitam)
                    Positioned(
                      left: 20,
                      right: 20,
                      bottom: 24,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(
                            sigmaX: 16,
                            sigmaY: 16,
                          ), // Kaca blur tingkat tinggi
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 24,
                            ),
                            decoration: BoxDecoration(
                              // Menggunakan Putih Transparan Tipis ala iOS Premium
                              color: Colors.white.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: Colors.white.withOpacity(
                                  0.28,
                                ), // Garis tepi kristal terang
                                width: 1.5,
                              ),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                // NAMA LENGKAP: Putih Solid + Soft Drop Shadow agar "Membumbung" & Jelas
                                Text(
                                  nama,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    letterSpacing: 0.4,
                                    shadows: [
                                      Shadow(
                                        color: Colors.black38,
                                        offset: Offset(0, 2),
                                        blurRadius: 6,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 8),

                                // EMAIL: Putih Transparan Cerah + Ikon Surat Pendukung
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.mail_outline_rounded,
                                      size: 16,
                                      color: Colors.white.withOpacity(0.85),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      email,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white.withOpacity(0.85),
                                        letterSpacing: 0.2,
                                        shadows: const [
                                          Shadow(
                                            color: Colors.black26,
                                            offset: Offset(0, 1),
                                            blurRadius: 4,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),

                                // BADGE ROLE: Hanya dirender jika rolenya adalah PETUGAS
                                if (isPetugas) ...[
                                  const SizedBox(height: 16),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 7,
                                    ),
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [
                                          AppColors.primaryOrange,
                                          Color(0xFFFF9B6A),
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(50),
                                      boxShadow: [
                                        BoxShadow(
                                          color: AppColors.primaryOrange
                                              .withOpacity(0.35),
                                          blurRadius: 12,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: Text(
                                      role.toUpperCase(),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 10,
                                        letterSpacing: 1.2,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // =====================================================
              // CONTENT LIST CARD
              // =====================================================
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // =========================================
                      // LAPORAN TERAKHIR (Khusus Penumpang)
                      // =========================================
                      if (!isPetugas) _buildLostReportDummy(),

                      const SizedBox(height: 28),

                      // =========================================
                      // DATA DIRI
                      // =========================================
                      _buildSectionHeader('INFORMASI DATA DIRI'),
                      const SizedBox(height: 14),

                      _buildInfoCard(
                        Icons.email_outlined,
                        'Alamat Email',
                        email,
                      ),
                      _buildInfoCard(
                        Icons.phone_android_rounded,
                        'Nomor Handphone',
                        noHp,
                      ),

                      if (!isPetugas)
                        _buildInfoCard(
                          Icons.badge_outlined,
                          'Nomor Induk Kependudukan (NIK)',
                          nik,
                        )
                      else
                        _buildInfoCard(
                          Icons.corporate_fare_rounded,
                          'Unit Kerja Operasional',
                          'Stasiun Gambir (GMR)',
                        ),

                      const SizedBox(height: 28),

                      // =========================================
                      // PENGATURAN
                      // =========================================
                      _buildSectionHeader('PENGATURAN APLIKASI'),
                      const SizedBox(height: 14),

                      _buildMenuCard(
                        Icons.lock_reset_rounded,
                        'Ubah Password Akun',
                      ),
                      _buildMenuCard(
                        Icons.shield_outlined,
                        'Kebijakan Privasi JejakKAI',
                      ),

                      const SizedBox(height: 35),

                      // =========================================
                      // LOGOUT
                      // =========================================
                      _buildLogoutButton(),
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

  // =========================================================
  // WIDGET HELPER SECTIONS
  // =========================================================
  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.bold,
        color: AppColors.textGray,
        letterSpacing: 1.1,
      ),
    );
  }

  Widget _buildLostReportDummy() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.primaryOrange.withOpacity(0.12),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(
              Icons.inventory_2_outlined,
              color: AppColors.primaryOrange,
              size: 28,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Laporan Kehilangan Terakhir',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Tas Ransel Hitam - KA Argo Bromo',
                  style: TextStyle(fontSize: 12, color: AppColors.textGray),
                ),
                SizedBox(height: 4),
                Text(
                  'Status: Sedang Diproses',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.primaryBlue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(IconData icon, String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primaryBlue.withOpacity(0.08),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppColors.primaryBlue, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textGray,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: AppColors.primaryOrange.withOpacity(0.5),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.025),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.textGray),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: AppColors.textDark,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios_rounded,
          size: 14,
          color: AppColors.textGray,
        ),
        onTap: () {},
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
      ),
    );
  }

  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.red.shade700,
          side: BorderSide(color: Colors.red.shade200, width: 1.5),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        onPressed: _handleLogout,
        icon: const Icon(Icons.power_settings_new_rounded, size: 22),
        label: const Text(
          'KELUAR DARI AKUN',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}
