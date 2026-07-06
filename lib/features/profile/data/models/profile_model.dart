import 'package:jejakkai/global_libraries.dart';

class ProfileModel extends ProfileEntity {
  const ProfileModel({
    required super.id,
    required super.email,
    required super.namaLengkap,
    super.nik,
    super.noHp,
    super.fotoUrl,
    required super.role,
    super.createdAt,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id']?.toString() ?? '',
      email: json['email'] ?? '',
      namaLengkap: json['nama_lengkap'] ?? '',
      nik: json['nik']?.toString(),
      noHp: json['no_hp'] ?? '',
      fotoUrl: json['foto_url'],
      role: json['role'] ?? 'penumpang',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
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
      'created_at': createdAt?.toIso8601String(),
    };
  }
}
