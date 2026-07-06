import 'package:equatable/equatable.dart';

class ProfileEntity extends Equatable {
  final String id;
  final String email;
  final String namaLengkap;
  final String? nik;
  final String? noHp;
  final String? fotoUrl;
  final String role;
  final DateTime? createdAt;

  const ProfileEntity({
    required this.id,
    required this.email,
    required this.namaLengkap,
    this.nik,
    this.noHp,
    this.fotoUrl,
    required this.role,
    this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    email,
    namaLengkap,
    nik,
    noHp,
    fotoUrl,
    role,
    createdAt,
  ];
}
