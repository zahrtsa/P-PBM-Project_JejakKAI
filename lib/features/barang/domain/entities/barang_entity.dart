import 'package:equatable/equatable.dart';

class BarangEntity extends Equatable {
  final String id;
  final String nomorLaporan;
  final String title;
  final String category;
  final String location;
  final String time;
  final String imageUrl;
  final String status;
  final String? rute;
  final String? description;
  final String? storage;

  const BarangEntity({
    required this.id,
    required this.nomorLaporan,
    required this.title,
    required this.category,
    required this.location,
    required this.time,
    required this.imageUrl,
    required this.status,
    this.rute,
    this.description,
    this.storage,
  });

  @override
  List<Object?> get props => [
    id,
    nomorLaporan,
    title,
    category,
    location,
    time,
    imageUrl,
    status,
    rute,
    description,
    storage,
  ];
}
