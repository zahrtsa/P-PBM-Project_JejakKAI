import 'package:flutter/material.dart';
import 'package:jejakkai/global_libraries.dart';
import 'package:jejakkai/routes.dart';

class DetailBarangPage extends StatelessWidget {
  final BarangEntity barang;

  const DetailBarangPage({super.key, required this.barang});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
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

            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: barang.imageUrl != null && barang.imageUrl!.isNotEmpty
                  ? Image.network(
                      barang.imageUrl!,
                      width: double.infinity,
                      height: 180,
                      fit: BoxFit.cover,
                    )
                  : Container(
                      width: double.infinity,
                      height: 180,
                      color: Colors.grey[200],
                      child: const Center(
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          color: Colors.grey,
                          size: 40,
                        ),
                      ),
                    ),
            ),

            const SizedBox(height: 20),

            Text(
              barang.title.isNotEmpty ? barang.title : '-',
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

            const SizedBox(height: 12),
            const Divider(color: Color(0xFFE5E7EB), thickness: 1),
            const SizedBox(height: 12),

            // KATEGORI & RUTE
            Row(
              children: [
                Expanded(
                  child: _buildSmallInfoTile(
                    'Kategori',
                    barang.category.isNotEmpty ? barang.category : '-',
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _buildSmallInfoTile('Rute', 'Jakarta – Bandung'),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // LOKASI
            _buildInfoTile(
              'Lokasi Ditemukan',
              barang.location.isNotEmpty ? barang.location : '-',
            ),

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
                (barang.description != null && barang.description!.isNotEmpty)
                    ? barang.description!
                    : 'Tidak ada deskripsi tambahan untuk barang ini.',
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
            _buildInfoTile('Tanggal & Waktu Ditemukan', barang.time ?? '-'),

            const SizedBox(height: 16),

            // PENYIMPANAN
            _buildInfoTile(
              'Lokasi Penyimpanan Barang',
              (barang.storage != null && barang.storage!.isNotEmpty)
                  ? barang.storage!
                  : 'Stasiun Gambir',
            ),

            const SizedBox(height: 32),

            // =========================================================
            // TOMBOL KLAIM BARANG (Terintegrasi Data Profil User)
            // =========================================================
            SizedBox(
              width: double.infinity,
              height: 50,
              child: BlocBuilder<ProfileBloc, ProfileState>(
                builder: (context, profileState) {
                  String namaLengkap = "Penumpang";
                  if (profileState is ProfileLoadedState) {
                    namaLengkap = profileState.user.namaLengkap;
                  }

                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryOrange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      Navigator.of(context).pushNamed(
                        AppRoutes.verifikasiIdentitas,
                        arguments: {
                          'itemId': barang.id,
                          'namaLengkapUser': namaLengkap,
                        },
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
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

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
