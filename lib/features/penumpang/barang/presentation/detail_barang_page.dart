import 'package:flutter/material.dart';
import '../../../../constants/app_colors.dart';
import 'verifikasi_identitas_page.dart'; // Import halaman verifikasi identitas Anda

class DetailBarangPage extends StatelessWidget {
  final Map<String, String> item;

  const DetailBarangPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        // PERBAIKAN: Menggunakan Clamping agar tidak stretching/membal saat di-scroll
        physics: const ClampingScrollPhysics(),
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: MediaQuery.of(context).padding.top + 12,
          bottom: 120,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            Row(
              children: [
                InkWell(
                  onTap: () => Navigator.of(context).pop(),
                  borderRadius: BorderRadius.circular(50),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Color(0xFFF3F4F6),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Color(0xFF4B5563),
                      size: 16,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                const Text(
                  'Detail Barang',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // FOTO
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                item['image']!,
                width: double.infinity,
                height: 180,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            // NAMA BARANG (Tetap Tebal Berwarna Biru)
            Text(
              item['title']!,
              softWrap: true,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E3A8A),
                height: 1.2,
              ),
            ),

            // PERBAIKAN: Garis tipis halus di bawah nama barang
            const SizedBox(height: 12),
            const Divider(color: Color(0xFFE5E7EB), thickness: 1),
            const SizedBox(height: 12),

            // KATEGORI & RUTE
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _buildSmallInfoTile('Kategori', item['category']!),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _buildSmallInfoTile(
                    'Rute',
                    item['rute'] ?? 'Jakarta – Bandung',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // LOKASI
            _buildInfoTile('Lokasi Ditemukan', item['location']!),

            const SizedBox(height: 16),

            // DESKRIPSI
            const Text(
              'Deskripsi',
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                item['description'] ??
                    'Tas ransel berwarna cokelat tua dengan aksen kulit pada bagian ritsleting. Terdapat gantungan kunci berbentuk miniatur kereta di sisi kanan. Kondisi fisik bersih.',
                softWrap: true,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF334155),
                  height: 1.5,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // TANGGAL
            _buildInfoTile('Tanggal & Waktu Ditemukan', item['time']!),

            const SizedBox(height: 16),

            // PENYIMPANAN
            _buildInfoTile(
              'Lokasi Penyimpanan Barang',
              item['storage'] ?? 'Stasiun Gambir',
            ),

            const SizedBox(height: 32),

            // TOMBOL KLAIM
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
                // DIKUSTOMISASI: Hanya mengubah fungsi klik di sini
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const VerifikasiIdentitasPage(),
                    ),
                  );
                },
                child: const Text(
                  'KLAIM BARANG',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper info tile kecil untuk Kategori & Rute (Teks diperkecil dan diperhalus)
  Widget _buildSmallInfoTile(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          softWrap: true,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1F2937),
            height: 1.3,
          ),
        ),
      ],
    );
  }

  // Helper info tile standar (Ketebalan teks diperhalus)
  Widget _buildInfoTile(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          softWrap: true,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1F2937),
            height: 1.3,
          ),
        ),
      ],
    );
  }
}
