import 'package:flutter/material.dart';

class BarangController extends ChangeNotifier {
  // 1. Kategori yang dipilih (Default: Semua)
  String _selectedCategory = 'Semua';
  String get selectedCategory => _selectedCategory;

  // 2. Kata kunci pencarian yang dimasukkan pengguna
  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  // 3. Master Data Dummy Barang Temuan
  final List<Map<String, String>> _masterBarangData = [
    {
      'title': 'Tumblr Tuku - Hitam',
      'category': 'Perlengkapan Pribadi',
      'location': 'Stasiun Manggarai - Jalur 8',
      'time': 'Ditemukan 2 jam yang lalu',
      'image':
          'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=500&auto=format&fit=crop&q=60',
    },
    {
      'title': 'Ransel Coklat',
      'category': 'Tas & Pakaian',
      'location': 'KA Argo Parahyangan - Gerbong 3',
      'time': 'Ditemukan 2 Mei 2026, 08:30',
      'image':
          'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500&auto=format&fit=crop&q=60',
    },
    {
      'title': 'Ipad Gen 10 Pink',
      'category': 'Elektronik',
      'location': 'Stasiun Tebet',
      'time': 'Ditemukan 1 Mei 2026, 20:30',
      'image':
          'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?w=500&auto=format&fit=crop&q=60',
    },
    {
      'title': 'Passport',
      'category': 'Dokumen',
      'location': 'KA Bandara - Gerbong 4',
      'time': 'Ditemukan 1 Mei 2026, 20:30',
      'image':
          'https://images.unsplash.com/photo-1534385842125-8c9ad0bd123c?w=500&auto=format&fit=crop&q=60',
    },
    {
      'title': 'Payung Lipat Biru',
      'category': 'Lain-lain',
      'location': 'Stasiun Gambir',
      'time': 'Ditemukan 30 April 2026, 14:15',
      'image':
          'https://images.unsplash.com/photo-1541807084-5c52b6b3adef?w=500&auto=format&fit=crop&q=60',
    },
  ];

  // 4. Getter untuk mengambil data yang sudah lolos filter Search & Kategori
  List<Map<String, String>> get filteredBarang {
    return _masterBarangData.where((barang) {
      // Logika Filter Kategori
      final bool matchesCategory =
          _selectedCategory == 'Semua' ||
          barang['category']!.toLowerCase() == _selectedCategory.toLowerCase();

      // Logika Filter Pencarian Teks (berdasarkan judul atau lokasi)
      final bool matchesSearch =
          barang['title']!.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          barang['location']!.toLowerCase().contains(
            _searchQuery.toLowerCase(),
          );

      return matchesCategory && matchesSearch;
    }).toList();
  }

  // 5. Fungsi untuk mengubah kategori aktif
  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners(); // Memberitahu UI untuk memperbarui tampilan secara real-time
  }

  // 6. Fungsi untuk memperbarui query pencarian teks
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners(); // Memberitahu UI untuk memperbarui tampilan secara real-time
  }
}
