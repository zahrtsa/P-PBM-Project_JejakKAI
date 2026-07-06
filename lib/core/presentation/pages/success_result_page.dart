import 'package:flutter/material.dart';
import 'package:jejakkai/global_libraries.dart';
import 'package:jejakkai/routes.dart';

enum SuccessType { klaim, laporan }

class SuccessResultPage extends StatelessWidget {
  final SuccessType type;
  final String generatedId;

  const SuccessResultPage({
    super.key,
    required this.type,
    required this.generatedId,
  });

  @override
  Widget build(BuildContext context) {
    final isKlaim = type == SuccessType.klaim;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon Checklist Berlingkar Hijau Soft
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Color(0xffE8F5E9),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check, color: Colors.green, size: 64),
            ),
            const SizedBox(height: 32),

            // Judul Utama Dinamis
            Text(
              isKlaim ? 'Klaim Terkirim!' : 'Laporan Terkirim!',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 12),

            // Sub-deskripsi
            Text(
              'Data Anda sudah kami terima. Petugas akan memproses verifikasi dalam 1×24 jam.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                height: 1.4,
              ),
            ),
            const SizedBox(height: 32),

            // Box Nomor Referensi
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
              decoration: BoxDecoration(
                color: const Color(0xffF8FAFC),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xffE2E8F0),
                  style: BorderStyle.solid,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    isKlaim
                        ? 'Nomor Referensi Klaim :'
                        : 'Nomor Referensi Laporan :',
                    style: TextStyle(fontSize: 13, color: Colors.blueGrey[700]),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    generatedId,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff1E293B),
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // =========================================================================
            // TOMBOL AKSI UTAMA (Membuka Riwayat dengan Tetap Mempertahankan Navbar)
            // =========================================================================
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryOrange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  elevation: 0,
                ),
                onPressed: () {
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    AppRoutes.mainLayoutPenumpang,
                    (route) => false,
                    arguments: {'initialTab': isKlaim ? 1 : 2},
                  );
                },
                child: Text(
                  isKlaim ? 'Lihat Status Klaim' : 'Lihat Status Laporan',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Tombol Kembali ke Beranda
            SizedBox(
              width: double.infinity,
              height: 50,
              child: TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: const Color(0xffF1F5F9),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                onPressed: () {
                  // Kembali ke halaman dashboard utama (tab index 0)
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    AppRoutes.mainLayoutPenumpang,
                    (route) => false,
                    arguments: {'initialTab': 0},
                  );
                },
                child: const Text(
                  'Kembali ke Beranda',
                  style: TextStyle(
                    color: Color(0xff64748B),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
