import 'package:jejakkai/global_libraries.dart';

abstract class LaporanState extends Equatable {
  const LaporanState();

  @override
  List<Object?> get props => [];
}

class LaporanInitialState extends LaporanState {}

class LaporanLoadingState extends LaporanState {}

class LaporanSubmittingState extends LaporanState {}

class LaporanSuccessState extends LaporanState {
  final String nomorLaporan;

  const LaporanSuccessState({required this.nomorLaporan});

  @override
  List<Object?> get props => [nomorLaporan];
}

class RiwayatLaporanLoadedState extends LaporanState {
  final List<LaporanEntity> riwayatLaporan;

  const RiwayatLaporanLoadedState(this.riwayatLaporan);

  @override
  List<Object?> get props => [riwayatLaporan];
}

class LaporanErrorState extends LaporanState {
  final String message;

  const LaporanErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
