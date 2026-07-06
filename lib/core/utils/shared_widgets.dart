import 'dart:io';
import 'package:flutter/material.dart';
import 'package:jejakkai/global_libraries.dart';

class SharedWidgets {
  // =========================================================================
  // NEW SECTION: KUSTOM JUDUL / LABEL INPUT (WARNA BIRU NAVY)
  // =========================================================================
  static Widget titleLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Color(0xFF1E3A8A), // Warna Biru Navy Tegas
        ),
      ),
    );
  }

  // =========================================================================
  // SECTION 1: KUSTOM INPUT FIELD (WARNA BORDER KELIHATAN BERSIH & TEGAS)
  // =========================================================================
  static InputDecoration customInputDecoration({
    required String hintText,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0), width: 1.5),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: AppColors.primaryOrange,
          width: 2.0,
        ),
      ),

      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFD32F2F), width: 1.5),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFD32F2F), width: 2.0),
      ),

      errorStyle: const TextStyle(
        color: Color(0xFFD32F2F),
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),

      hoverColor: AppColors.primaryOrange.withOpacity(0.05),
      suffixIcon: suffixIcon,
    );
  }

  // =========================================================================
  // SECTION 2: KUSTOM LOADING INDICATOR (ORANGE KHAS KAI)
  // =========================================================================
  static Widget loadingIndicator() {
    return const Center(
      child: CircularProgressIndicator(
        color: AppColors.primaryOrange,
        strokeWidth: 3,
      ),
    );
  }

  // =========================================================================
  // SECTION 3: KUSTOM TOMBOL UTAMA (PRIMARY ORANGE BUTTON)
  // =========================================================================
  static Widget primaryOrangeButton({
    required String text,
    required VoidCallback? onPressed,
    bool isLoading = false,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryOrange,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.primaryOrange.withOpacity(0.6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: isLoading
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2.5,
                ),
              )
            : Text(
                text,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

  // =========================================================================
  // SECTION 4: KUSTOM TOMBOL SEKUNDER (SECONDARY BLUE BUTTON)
  // =========================================================================
  static Widget secondaryBlueButton({
    required String text,
    required VoidCallback? onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primaryBlue,
          backgroundColor: AppColors.primaryBlue.withOpacity(0.06),
          side: const BorderSide(color: AppColors.primaryBlue, width: 1.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // =========================================================================
  // SECTION 5: KUSTOM BADGE STATUS (PERBAIKAN LABEL 'DISETUJUI')
  // =========================================================================
  static final Map<String, dynamic> _statusMap = {
    'diproses': {
      'text': 'Diproses',
      'bgColor': const Color(0xFFFEF0C7),
      'textColor': const Color(0xFFDC6803),
    },
    'ditemukan': {
      'text': 'Ditemukan',
      'bgColor': const Color(0xFFE0F2FE),
      'textColor': const Color(0xFF0369A1),
    },

    'selesai': {
      'text': 'Selesai',
      'bgColor': const Color(0xFFD1FADF),
      'textColor': const Color(0xFF027A48),
    },
    'menunggu konfirmasi': {
      'text': 'Diproses',
      'bgColor': const Color(0xFFFEF0C7),
      'textColor': const Color(0xFFDC6803),
    },
    'disetujui': {
      'text': 'Disetujui',
      'bgColor': const Color(0xFFD1FADF),
      'textColor': const Color(0xFF027A48),
    },
    'diterima': {
      // Fallback jika ada status diterima
      'text': 'Diterima',
      'bgColor': const Color(0xFFD1FADF),
      'textColor': const Color(0xFF027A48),
    },
    'ditolak': {
      'text': 'Ditolak',
      'bgColor': const Color(0xFFFEE4E2),
      'textColor': const Color(0xFFB42318),
    },
    'tersedia': {
      'text': 'Tersedia',
      'bgColor': AppColors.bgField,
      'textColor': AppColors.textDark,
    },
  };

  static Widget statusBadge({required String statusLabel}) {
    final data = _statusMap[statusLabel.toLowerCase()];
    if (data == null) return const SizedBox();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: data['bgColor'],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        data['text'],
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: data['textColor'],
        ),
      ),
    );
  }

  // =========================================================================
  // SECTION 6: KOTAK UPLOAD FOTO (DISESUAIKAN WARNA BIRU TERANG SESUAI CONTOH)
  // =========================================================================
  static Widget uploadPhotoBox({
    required VoidCallback onTap,
    VoidCallback? onDelete,
    String? currentImagePath,
    String? imageUrl,
  }) {
    final bool hasLocalImage =
        currentImagePath != null && currentImagePath.isNotEmpty;
    final bool hasNetworkImage = imageUrl != null && imageUrl.isNotEmpty;
    final bool hasImage = hasLocalImage || hasNetworkImage;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 190,
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFCBD5E1), width: 1.5),
        ),
        child: hasImage
            ? ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: hasLocalImage
                          ? Image.file(
                              File(currentImagePath),
                              fit: BoxFit.cover,
                            )
                          : Image.network(
                              imageUrl!,
                              fit: BoxFit.cover,
                              errorBuilder: (c, e, s) => const Center(
                                child: Icon(
                                  Icons.broken_image,
                                  color: Colors.grey,
                                  size: 40,
                                ),
                              ),
                            ),
                    ),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        color: Colors.black.withOpacity(0.5),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.edit, color: Colors.white, size: 16),
                            SizedBox(width: 6),
                            Text(
                              'Ketuk untuk ganti foto',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (onDelete != null)
                      Positioned(
                        top: 12,
                        right: 12,
                        child: GestureDetector(
                          onTap: () {
                            onDelete();
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.delete_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: const BoxDecoration(
                      color: Color(0xFFEEF2F6),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.image_rounded,
                      size: 32,
                      color: Color(0xFF1E3A8A),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Ketuk untuk pilih foto',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Format: JPEG, JPG, PNG (Maks. 5MB)',
                    style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                  ),
                ],
              ),
      ),
    );
  }

  // =========================================================================
  // SECTION 7: KUSTOM CATEGORY TAB BAR
  // =========================================================================
  static Widget categoryItem({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    bool isActiveGray = false,
  }) {
    Color getBgColor() {
      if (isSelected) return AppColors.primaryOrange;
      return isActiveGray ? const Color(0xFFF1F5F9) : Colors.white;
    }

    Border? getBorder() {
      if (isSelected) return null;
      return isActiveGray ? null : Border.all(color: const Color(0xFFE2E8F0));
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: getBgColor(),
          border: getBorder(),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : const Color(0xFF64748B),
            ),
          ),
        ),
      ),
    );
  }

  // =========================================================================
  // SECTION 8: KUSTOM CARD BARANG TEMUAN (FIXED HERO TAG)
  // =========================================================================
  static Widget barangTemuanCard({
    required String title,
    required String category,
    required String location,
    required String time,
    required String imageUrl,
    required VoidCallback onTap,
    required String heroTag,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.01),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(color: const Color(0xFFEDF2F7)),
        ),
        child: Row(
          children: [
            Hero(
              tag: heroTag,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  imageUrl,
                  width: 75,
                  height: 75,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 75,
                    height: 75,
                    color: const Color(0xFFEDF2F7),
                    child: const Icon(Icons.broken_image, color: Colors.grey),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A202C),
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    category,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFFA0AEC0),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_rounded,
                        color: AppColors.primaryOrange,
                        size: 12,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          location,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 10,
                            color: AppColors.primaryOrange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      const Icon(
                        SolarIconsOutline.clockCircle,
                        color: Color(0xFFA0AEC0),
                        size: 12,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        time,
                        style: const TextStyle(
                          fontSize: 10,
                          color: Color(0xFF718096),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================================
  // SECTION 9: KUSTOM CARD RIWAYAT KLAIM
  // =========================================================================
  static Widget claimHistoryCard({
    required String title,
    required String idClaim,
    required String date,
    required String statusLabel,
    required String imageUrl,
    required VoidCallback onDelete,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEDF2F7)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E293B),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 6, left: 4),
                      child: InkWell(
                        onTap: onDelete,
                        borderRadius: BorderRadius.circular(4),
                        child: const Icon(
                          SolarIconsOutline.trashBinMinimalistic,
                          color: Color(0xFF94A3B8),
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'ID : $idClaim',
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF64748B),
                  ),
                ),
                Text(
                  'Diajukan $date',
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF64748B),
                  ),
                ),
                const SizedBox(height: 8),
                statusBadge(statusLabel: statusLabel),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
