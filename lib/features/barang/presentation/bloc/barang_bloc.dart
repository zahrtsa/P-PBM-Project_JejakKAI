import 'dart:math';
import 'package:jejakkai/global_libraries.dart';

class BarangBloc extends Bloc<BarangEvent, BarangState> {
  final GetAllBarangUseCase getAllBarangUseCase;
  final TambahBarangUseCase tambahBarangUseCase;
  final UpdateBarangUseCase updateBarangUseCase;
  final HapusBarangUseCase hapusBarangUseCase;

  BarangBloc({
    required this.getAllBarangUseCase,
    required this.tambahBarangUseCase,
    required this.updateBarangUseCase,
    required this.hapusBarangUseCase,
  }) : super(BarangLoadingState()) {
    // =========================================================================
    // 1. MEMUAT SELURUH DATA BARANG TEMUAN
    // =========================================================================
    on<LoadAllBarangEvent>((event, emit) async {
      emit(BarangLoadingState());
      try {
        final barangList = await getAllBarangUseCase();
        emit(
          BarangLoadedState(allBarang: barangList, filteredBarang: barangList),
        );
      } catch (e) {
        emit(BarangErrorState(e.toString()));
      }
    });

    // =========================================================================
    // 2. LOGIKA PENCARIAN LIVE SEARCH
    // =========================================================================
    on<SearchBarangEvent>((event, emit) {
      if (state is BarangLoadedState) {
        final currentState = state as BarangLoadedState;
        final query = event.query.toLowerCase();

        final filtered = currentState.allBarang.where((barang) {
          final matchesCategory =
              currentState.selectedCategory == 'Semua' ||
              barang.category == currentState.selectedCategory;
          final matchesSearch =
              barang.title.toLowerCase().contains(query) ||
              barang.location.toLowerCase().contains(query);
          return matchesCategory && matchesSearch;
        }).toList();

        emit(
          currentState.copyWith(filteredBarang: filtered, searchQuery: query),
        );
      }
    });

    // =========================================================================
    // 3. MEMFILTER DATA BERDASARKAN KATEGORI CHIP
    // =========================================================================
    on<ChangeCategoryEvent>((event, emit) {
      if (state is BarangLoadedState) {
        final currentState = state as BarangLoadedState;

        final filtered = currentState.allBarang.where((barang) {
          final matchesCategory =
              event.category == 'Semua' || barang.category == event.category;
          final matchesSearch =
              barang.title.toLowerCase().contains(currentState.searchQuery) ||
              barang.location.toLowerCase().contains(currentState.searchQuery);
          return matchesCategory && matchesSearch;
        }).toList();

        emit(
          currentState.copyWith(
            filteredBarang: filtered,
            selectedCategory: event.category,
          ),
        );
      }
    });

    // =========================================================================
    // 4. MENAMBAH DATA BARANG TEMUAN BARU (TABEL: found_items)
    // =========================================================================
    on<TambahBarangTemuanEvent>((event, emit) async {
      emit(BarangLoadingState());
      try {
        final petugasId = Supabase.instance.client.auth.currentUser?.id;

        final DateTime now = DateTime.now();
        final String year = now.year.toString().substring(2);
        final String month = now.month.toString().padLeft(2, '0');
        final String day = now.day.toString().padLeft(2, '0');
        final int randomNum = Random().nextInt(1000);
        final String autoNomorLaporan =
            "KAI-LPR-$year$month$day-${randomNum.toString().padLeft(3, '0')}";

        final Map<String, dynamic> barangPayload = {
          'nomor_laporan': autoNomorLaporan,
          'nama_barang': event.title,
          'kategori_barang': event.category,
          'lokasi_ditemukan': event.location,
          'lokasi_penyimpanan': event.lokasiPenyimpanan,
          'rute_berangkat': event.ruteBerangkat.isEmpty
              ? ''
              : event.ruteBerangkat,
          'rute_tujuan': event.ruteTujuan.isEmpty ? '' : event.ruteTujuan,
          'deskripsi': event.description.isEmpty ? '' : event.description,
          'local_image_path': event.localImagePath,
          'petugas_id': petugasId,
        };

        await tambahBarangUseCase.execute(barangPayload);

        emit(
          const AksiPetugasSuccessState(
            'Barang temuan baru berhasil disimpan!',
          ),
        );
      } catch (e) {
        emit(BarangErrorState(e.toString()));
      }
    });

    // =========================================================================
    // 5. MENGEDIT DETAIL DATA (FIXED PAYLOAD SNAKE_CASE UNTUK found_items)
    // =========================================================================
    on<EditBarangTemuanEvent>((event, emit) async {
      emit(BarangLoadingState());
      try {
        final Map<String, dynamic> dbPayload = {};

        if (event.barangData.containsKey('title'))
          dbPayload['nama_barang'] = event.barangData['title'];
        if (event.barangData.containsKey('category'))
          dbPayload['kategori_barang'] = event
              .barangData['category']; // 🟢 Diubah dari 'category' ke 'kategori_barang' agar tidak ditolak PostgreSQL
        if (event.barangData.containsKey('location'))
          dbPayload['lokasi_ditemukan'] = event.barangData['location'];
        if (event.barangData.containsKey('storage'))
          dbPayload['lokasi_penyimpanan'] = event.barangData['storage'];
        if (event.barangData.containsKey('description'))
          dbPayload['deskripsi'] = event.barangData['description'];
        if (event.barangData.containsKey('time'))
          dbPayload['waktu_ditemukan'] = event.barangData['time'];

        await updateBarangUseCase.execute(event.id, dbPayload);

        emit(const AksiPetugasSuccessState('Data barang berhasil diperbarui!'));

        final barangList = await getAllBarangUseCase();
        emit(
          BarangLoadedState(allBarang: barangList, filteredBarang: barangList),
        );
      } catch (e) {
        emit(BarangErrorState(e.toString()));
      }
    });

    // =========================================================================
    // 6. MENGHAPUS DATA BARANG TEMUAN (AUTO-REFRESH UI VIA UseCase)
    // =========================================================================
    on<HapusBarangTemuanEvent>((event, emit) async {
      emit(BarangLoadingState());
      try {
        await hapusBarangUseCase.execute(event.id);

        emit(
          const AksiPetugasSuccessState(
            'Barang temuan berhasil dihapus dari sistem!',
          ),
        );

        final barangList = await getAllBarangUseCase();

        emit(
          BarangLoadedState(allBarang: barangList, filteredBarang: barangList),
        );
      } catch (e) {
        emit(BarangErrorState(e.toString()));
      }
    });
  }
}
