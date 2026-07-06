import 'dart:io';
import 'package:jejakkai/global_libraries.dart';

abstract class LaporanEvent extends Equatable {
  const LaporanEvent();

  @override
  List<Object?> get props => [];
}

class LoadRiwayatLaporanEvent extends LaporanEvent {}

class CreateLaporanEvent extends LaporanEvent {
  final LaporanEntity laporan;
  final File? imageFile;

  const CreateLaporanEvent(this.laporan, {this.imageFile});

  @override
  List<Object?> get props => [laporan, imageFile];
}

class UpdateLaporanEvent extends LaporanEvent {
  final LaporanEntity laporan;
  final File? imageFile;

  const UpdateLaporanEvent(this.laporan, {this.imageFile});

  @override
  List<Object?> get props => [laporan, imageFile];
}

class UpdateStatusLaporanEvent extends LaporanEvent {
  final String id;
  final String statusBaru;
  const UpdateStatusLaporanEvent({required this.id, required this.statusBaru});

  @override
  List<Object?> get props => [id, statusBaru];
}

class DeleteLaporanEvent extends LaporanEvent {
  final String id;
  const DeleteLaporanEvent(this.id);

  @override
  List<Object?> get props => [id];
}
