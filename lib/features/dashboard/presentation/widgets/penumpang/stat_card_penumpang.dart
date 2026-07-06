import 'package:flutter/material.dart';

class StatCardPenumpang extends StatelessWidget {
  final int laporanAktif;
  final int barangDitemukan;
  final int menungguKlaim;

  const StatCardPenumpang({
    super.key,
    required this.laporanAktif,
    required this.barangDitemukan,
    required this.menungguKlaim,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 10),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1D4ED8), Color(0xFF3B82F6)],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2563EB).withValues(alpha: 0.35),
            blurRadius: 25,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // 2. Kirim data dinamis yang sudah diubah ke String
          _buildStatItem('$laporanAktif', 'Laporan\nAktif'),
          _buildStatDivider(),
          _buildStatItem('$barangDitemukan', 'Barang\nDitemukan'),
          _buildStatDivider(),
          _buildStatItem('$menungguKlaim', 'Menunggu\nKlaim'),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 9.5,
            color: Colors.white70,
            height: 1.2,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildStatDivider() {
    return Container(
      height: 28,
      width: 1,
      color: Colors.white.withValues(alpha: 0.15),
    );
  }
}
