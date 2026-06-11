import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';
import '../../../../core/utils/shared_widgets.dart';
import '../../../../constants/app_colors.dart';
import '../controller/barang_controller.dart';
import 'detail_barang_page.dart';

class AllBarangPage extends StatefulWidget {
  const AllBarangPage({super.key});

  @override
  State<AllBarangPage> createState() => _AllBarangPageState();
}

class _AllBarangPageState extends State<AllBarangPage> {
  final BarangController _controller = BarangController();
  final TextEditingController _searchController = TextEditingController();

  final List<String> _categories = [
    'Semua',
    'Elektronik',
    'Dokumen',
    'Tas & Pakaian',
    'Perlengkapan Pribadi',
    'Lain-lain',
  ];

  @override
  void initState() {
    super.initState();
    _controller.addListener(_updateUI);
  }

  void _updateUI() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller.removeListener(_updateUI);
    _searchController.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredBarang = _controller.filteredBarang;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FA),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // =========================================================================
          // HEADER SEARCH SECTION (DENGAN BUTTON BACK LINGKARAN TRANSPARAN)
          // =========================================================================
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(
              top: 50, // Disesuaikan agar pas dengan notch HP
              left: 16,
              right: 16,
              bottom: 24,
            ),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF1E3A8A), Color(0xFF2563EB)],
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    // TOMBOL BACK DENGAN LINGKARAN BIRU PUDAR / TRANSPARAN
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(
                          alpha: 0.2,
                        ), // Membuat warna putih transparan di atas gradasi biru
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        alignment: Alignment.center,
                        padding: const EdgeInsets.only(
                          left: 6,
                        ), // Offset sedikit ke kanan agar icon arrow pas di tengah lingkaran
                        icon: const Icon(
                          Icons.arrow_back_ios,
                          color: Colors.white,
                          size: 16,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Text(
                      'Barang Temuan',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // INPUT TEXTFIELD SEARCH
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      _controller.setSearchQuery(value);
                    },
                    decoration: InputDecoration(
                      hintText: 'Cari Barang...',
                      hintStyle: const TextStyle(
                        color: Color(0xFFA0AEC0),
                        fontSize: 14,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                      border: InputBorder.none,
                      suffixIcon: const Icon(
                        SolarIconsOutline.magnifier,
                        color: Color(0xFFA0AEC0),
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // =========================================================================
          // HORIZONTAL CATEGORY SECTION
          // =========================================================================
          const Padding(
            padding: EdgeInsets.only(left: 20, top: 20, bottom: 10),
            child: Text(
              'Kategori',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryBlue,
              ),
            ),
          ),

          SizedBox(
            height: 38,
            child: ScrollConfiguration(
              behavior: ScrollConfiguration.of(context).copyWith(
                dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse},
              ),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                padding: const EdgeInsets.only(left: 16, right: 32),
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final categoryName = _categories[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: SharedWidgets.categoryItem(
                      label: categoryName,
                      isSelected: _controller.selectedCategory == categoryName,
                      onTap: () {
                        _controller.setCategory(categoryName);
                      },
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 16),

          // =========================================================================
          // SCROLLABLE LIST CARD BARANG TEMUAN
          // =========================================================================
          Expanded(
            child: filteredBarang.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          SolarIconsOutline.box,
                          size: 48,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Tidak ada barang hasil pencarian',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.only(
                      left: 20,
                      right: 20,
                      top: 0,
                      bottom: 20,
                    ),
                    itemCount: filteredBarang.length,
                    itemBuilder: (context, index) {
                      final item = filteredBarang[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: SharedWidgets.barangTemuanCard(
                          title: item['title']!,
                          category: item['category']!,
                          location: item['location']!,
                          time: item['time']!,
                          imageUrl: item['image']!,
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) =>
                                    DetailBarangPage(item: item),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
