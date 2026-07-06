import 'package:equatable/equatable.dart';

class LaporanEntity extends Equatable {
  final String id;
  final String userId;
  final String nomorLaporan;
  final String title;
  final String category;
  final String locationType;
  final String? station;
  final String? routeFrom;
  final String? routeTo;
  final String specificArea;
  final DateTime incidentTime;
  final String reporterName;
  final String whatsapp;
  final String description;
  final String status;
  final String? imageUrl;
  final DateTime createdAt;

  const LaporanEntity({
    required this.id,
    required this.userId,
    required this.nomorLaporan,
    required this.title,
    required this.category,
    required this.locationType,
    this.station,
    this.routeFrom,
    this.routeTo,
    required this.specificArea,
    required this.incidentTime,
    required this.reporterName,
    required this.whatsapp,
    required this.description,
    required this.status,
    this.imageUrl,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    userId,
    nomorLaporan,
    title,
    category,
    locationType,
    station,
    routeFrom,
    routeTo,
    specificArea,
    incidentTime,
    reporterName,
    whatsapp,
    description,
    status,
    imageUrl,
    createdAt,
  ];
}
