import 'package:equatable/equatable.dart';

abstract class BarangEvent extends Equatable {
  const BarangEvent();

  @override
  List<Object?> get props => [];
}

// =========================================================================
// SECTION 1: EVENT MANAJEMEN BARANG (PENUMPANG)
// =========================================================================

class LoadAllBarangEvent extends BarangEvent {}

class SearchBarangEvent extends BarangEvent {
  final String query;
  const SearchBarangEvent(this.query);

  @override
  List<Object?> get props => [query];
}

class ChangeCategoryEvent extends BarangEvent {
  final String category;
  const ChangeCategoryEvent(this.category);

  @override
  List<Object?> get props => [category];
}

// =========================================================================
// SECTION 2: EVENT MANAJEMEN BARANG (PETUGAS)
// =========================================================================

class TambahBarangTemuanEvent extends BarangEvent {
  final String title;
  final String category;
  final String location;
  final String lokasiPenyimpanan;
  final String ruteBerangkat;
  final String ruteTujuan;
  final String description;
  final String localImagePath;
  final String? petugasId;

  const TambahBarangTemuanEvent({
    required this.title,
    required this.category,
    required this.location,
    required this.lokasiPenyimpanan,
    required this.ruteBerangkat,
    required this.ruteTujuan,
    required this.description,
    required this.localImagePath,
    this.petugasId,
  });

  @override
  List<Object?> get props => [
    title,
    category,
    location,
    lokasiPenyimpanan,
    ruteBerangkat,
    ruteTujuan,
    description,
    localImagePath,
    petugasId,
  ];
}

class EditBarangTemuanEvent extends BarangEvent {
  final String id;
  final Map<String, dynamic> barangData;
  const EditBarangTemuanEvent(this.id, this.barangData);

  @override
  List<Object?> get props => [id, barangData];
}

class HapusBarangTemuanEvent extends BarangEvent {
  final String id;
  const HapusBarangTemuanEvent(this.id);

  @override
  List<Object?> get props => [id];
}
