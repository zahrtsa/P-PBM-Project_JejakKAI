import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jejakkai/global_libraries.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GetLatestBarangTemuan getLatestBarangTemuan;
  List<BarangEntity> _cachedBarang = [];

  DashboardBloc({required this.getLatestBarangTemuan})
    : super(DashboardInitial()) {
    // Handler untuk event muat data
    on<LoadDashboardDataEvent>((event, emit) async {
      emit(DashboardLoading(tabIndex: state.tabIndex));
      try {
        final barang = await getLatestBarangTemuan();
        _cachedBarang = barang;
        emit(DashboardLoaded(tabIndex: state.tabIndex, barangTerbaru: barang));
      } catch (e) {
        emit(DashboardError(tabIndex: state.tabIndex, message: e.toString()));
      }
    });

    // Handler untuk event pindah tab navigasi
    on<ChangeTabEvent>((event, emit) {
      if (state is DashboardLoaded) {
        emit(
          DashboardLoaded(tabIndex: event.index, barangTerbaru: _cachedBarang),
        );
      } else {
        emit(DashboardInitial(tabIndex: event.index));
      }
    });
  }
}
