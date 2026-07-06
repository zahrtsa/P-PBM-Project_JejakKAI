import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String email;
  final String namaLengkap;
  final String? nik;
  final String? noHp;
  final String? fotoUrl;
  final String role;

  const UserEntity({
    required this.id,
    required this.email,
    required this.namaLengkap,
    this.nik,
    this.noHp,
    this.fotoUrl,
    required this.role,
  });

  @override
  List<Object?> get props => [id, email, namaLengkap, nik, noHp, fotoUrl, role];
}
