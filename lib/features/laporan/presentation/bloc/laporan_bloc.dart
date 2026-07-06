import 'package:jejakkai/global_libraries.dart';

class LaporanBloc extends Bloc<LaporanEvent, LaporanState> {
  final GetRiwayatLaporanUsecase getRiwayatLaporanUsecase;
  final CreateLaporanUsecase createLaporanUsecase;
  final DeleteLaporanUsecase deleteLaporanUsecase;
  final UpdateLaporanUsecase updateLaporanUsecase;
  final UpdateStatusLaporanUsecase updateStatusLaporanUsecase;

  LaporanBloc({
    required this.getRiwayatLaporanUsecase,
    required this.createLaporanUsecase,
    required this.deleteLaporanUsecase,
    required this.updateLaporanUsecase,
    required this.updateStatusLaporanUsecase,
  }) : super(LaporanInitialState()) {
    on<LoadRiwayatLaporanEvent>(_onLoadRiwayatLaporan);
    on<CreateLaporanEvent>(_onCreateLaporan);
    on<UpdateLaporanEvent>(_onUpdateLaporan);
    on<UpdateStatusLaporanEvent>(_onUpdateStatusLaporan);
    on<DeleteLaporanEvent>(_onDeleteLaporan);
  }

  Future<void> _onLoadRiwayatLaporan(
    LoadRiwayatLaporanEvent event,
    Emitter<LaporanState> emit,
  ) async {
    emit(LaporanLoadingState());
    try {
      final data = await getRiwayatLaporanUsecase();
      emit(RiwayatLaporanLoadedState(data));
    } catch (e) {
      emit(LaporanErrorState(e.toString()));
    }
  }

  Future<void> _onCreateLaporan(
    CreateLaporanEvent event,
    Emitter<LaporanState> emit,
  ) async {
    emit(LaporanSubmittingState());
    try {
      await createLaporanUsecase(event.laporan, event.imageFile);
      emit(LaporanSuccessState(nomorLaporan: event.laporan.nomorLaporan));
    } catch (e) {
      emit(LaporanErrorState(e.toString()));
    }
  }

  Future<void> _onUpdateLaporan(
    UpdateLaporanEvent event,
    Emitter<LaporanState> emit,
  ) async {
    emit(LaporanSubmittingState());
    try {
      await updateLaporanUsecase(event.laporan, event.imageFile);
      emit(LaporanSuccessState(nomorLaporan: event.laporan.nomorLaporan));
    } catch (e) {
      emit(LaporanErrorState(e.toString()));
    }
  }

  Future<void> _onUpdateStatusLaporan(
    UpdateStatusLaporanEvent event,
    Emitter<LaporanState> emit,
  ) async {
    emit(LaporanSubmittingState());
    try {
      await updateStatusLaporanUsecase(event.id, event.statusBaru);
      emit(LaporanSuccessState(nomorLaporan: event.id));
    } catch (e) {
      emit(LaporanErrorState(e.toString()));
    }
  }

  Future<void> _onDeleteLaporan(
    DeleteLaporanEvent event,
    Emitter<LaporanState> emit,
  ) async {
    print("BLOC DEBUG: Memulai proses hapus untuk ID -> ${event.id}");

    if (event.id.isEmpty || event.id == 'null') {
      print("BLOC DEBUG ERROR: ID yang dikirim dari UI Kosong/Null!");
      emit(
        LaporanErrorState("Gagal menghapus: ID laporan tidak valid (kosong)."),
      );
      return;
    }

    try {
      emit(LaporanLoadingState());

      print("BLOC DEBUG: Menjalankan deleteLaporanUsecase...");
      await deleteLaporanUsecase(event.id);
      print("BLOC DEBUG: deleteLaporanUsecase BERHASIL.");

      print("BLOC DEBUG: Mengambil data riwayat terbaru...");
      final dataTerbaru = await getRiwayatLaporanUsecase();
      print(
        "BLOC DEBUG: Berhasil mengambil data terbaru. Jumlah data: ${dataTerbaru.length}",
      );

      emit(RiwayatLaporanLoadedState(dataTerbaru));
      print("BLOC DEBUG: State RiwayatLaporanLoadedState berhasil di-emit.");
    } catch (e, stacktrace) {
      print("BLOC DEBUG CRASH: Terjadi error saat hapus data!");
      print("Error: $e");
      print("Stacktrace: $stacktrace");

      try {
        final dataLama = await getRiwayatLaporanUsecase();
        emit(RiwayatLaporanLoadedState(dataLama));
      } catch (_) {
        emit(LaporanErrorState(e.toString()));
      }
    }
  }
}
