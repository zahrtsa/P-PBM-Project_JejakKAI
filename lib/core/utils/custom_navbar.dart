import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart'; // Import standar solar_icons
import '../../../constants/app_colors.dart'; // Sesuaikan path AppColors-mu

class CustomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          // PERBAIKAN VERTICAL: Dibungkus dengan EdgeInsets.symmetric agar tidak eror
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // 1. TOMBOL BERANDA
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onTap(0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        currentIndex == 0
                            ? SolarIconsBold.homeAngle
                            : SolarIconsOutline.homeAngle,
                        size: 24,
                        color: currentIndex == 0
                            ? AppColors.primaryOrange
                            : const Color(0xFF9A9A9A),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Beranda',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: currentIndex == 0
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: currentIndex == 0
                              ? AppColors.primaryOrange
                              : const Color(0xFF9A9A9A),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // 2. TOMBOL LAPORAN
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onTap(1),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        currentIndex == 1
                            ? SolarIconsBold.fileText
                            : SolarIconsOutline.fileText,
                        size: 24,
                        color: currentIndex == 1
                            ? AppColors.primaryOrange
                            : const Color(0xFF9A9A9A),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Laporan',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: currentIndex == 1
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: currentIndex == 1
                              ? AppColors.primaryOrange
                              : const Color(0xFF9A9A9A),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // 3. TOMBOL BARANG
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onTap(2),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        currentIndex == 2
                            ? SolarIconsBold.box
                            : SolarIconsBold.box,
                        size: 24,
                        color: currentIndex == 2
                            ? AppColors.primaryOrange
                            : const Color(0xFF9A9A9A),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Barang',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: currentIndex == 2
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: currentIndex == 2
                              ? AppColors.primaryOrange
                              : const Color(0xFF9A9A9A),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // 4. TOMBOL PROFILE
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onTap(3),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        currentIndex == 3
                            ? Icons.account_circle_rounded
                            : SolarIconsOutline.userCircle,
                        size: 24,
                        color: currentIndex == 3
                            ? AppColors.primaryOrange
                            : const Color(0xFF9A9A9A),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Profile',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: currentIndex == 3
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: currentIndex == 3
                              ? AppColors.primaryOrange
                              : const Color(0xFF9A9A9A),
                        ),
                      ),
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
}
