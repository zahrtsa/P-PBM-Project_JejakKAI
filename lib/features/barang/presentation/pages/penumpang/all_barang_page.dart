import 'package:flutter/gestures.dart'; // Dibutuhkan untuk PointerDeviceKind
import 'package:jejakkai/routes.dart';
import 'package:jejakkai/global_libraries.dart';

class AllBarangPage extends StatefulWidget {
  const AllBarangPage({super.key});

  @override
  State<AllBarangPage> createState() => _AllBarangPageState();
}

class _AllBarangPageState extends State<AllBarangPage> {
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
    // Tarik data dari Supabase via BLoC saat halaman pertama kali dibuka
    context.read<BarangBloc>().add(LoadAllBarangEvent());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FA),
      body: BlocBuilder<BarangBloc, BarangState>(
        builder: (context, state) {
          List<BarangEntity> filteredBarang = [];
          String selectedCategory = 'Semua';

          // Membaca data jika state-nya sudah sukses termuat
          if (state is BarangLoadedState) {
            filteredBarang = state.filteredBarang;
            selectedCategory = state.selectedCategory;
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // =========================================================================
              // HEADER SEARCH SECTION
              // =========================================================================
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(
                  top: 50,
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
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.only(left: 6),
                            icon: const Icon(
                              Icons.arrow_back_ios,
                              color: Colors.white,
                              size: 16,
                            ),
                            onPressed: () => Navigator.pop(context),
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
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(26),
                      ),
                      child: TextField(
                        controller: _searchController,
                        onChanged: (value) {
                          context.read<BarangBloc>().add(
                            SearchBarangEvent(value),
                          );
                        },
                        decoration: const InputDecoration(
                          hintText: 'Cari Barang...',
                          hintStyle: TextStyle(
                            color: Color(0xFFA0AEC0),
                            fontSize: 14,
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                          ),
                          border: InputBorder.none,
                          suffixIcon: Icon(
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
                    dragDevices: {
                      PointerDeviceKind.touch,
                      PointerDeviceKind.mouse,
                    },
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
                          isSelected: selectedCategory == categoryName,
                          onTap: () {
                            context.read<BarangBloc>().add(
                              ChangeCategoryEvent(categoryName),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // =========================================================================
              // LIST CARD BARANG TEMUAN (DENGAN PENANGANAN STATE LOADING & ERROR)
              // =========================================================================
              Expanded(
                child: Builder(
                  builder: (context) {
                    // 1. TAMPILAN LOADING
                    if (state is BarangLoadingState) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primaryBlue,
                        ),
                      );
                    }

                    // 2. TAMPILAN ERROR
                    if (state is BarangErrorState) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Text(
                            state.message,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
                      );
                    }

                    // 3. TAMPILAN KOSONG
                    if (filteredBarang.isEmpty) {
                      return Center(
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
                      );
                    }

                    // 4. TAMPILAN DATANYA ADA (LOADED)
                    return ListView.builder(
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
                            title: item.title,
                            category: item.category,
                            location: item.location,
                            time: item.time,
                            imageUrl: item.imageUrl,
                            heroTag: 'barang_${item.id}',
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                AppRoutes.detailBarang,
                                arguments: item,
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
