import 'package:jejakkai/features/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.email,
    required super.namaLengkap,
    super.nik,
    super.noHp,
    super.fotoUrl,
    required super.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      namaLengkap: json['nama_lengkap'] ?? '',
      nik: json['nik'],
      noHp: json['no_hp'],
      fotoUrl: json['foto_url'],
      role: json['role'] ?? 'penumpang',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'nama_lengkap': namaLengkap,
      'nik': nik,
      'no_hp': noHp,
      'foto_url': fotoUrl,
      'role': role,
    };
  }
}
