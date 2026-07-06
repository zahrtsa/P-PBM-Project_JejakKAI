import 'package:jejakkai/global_libraries.dart';

class ClaimModel extends ClaimEntity {
  const ClaimModel({
    required super.id,
    required super.itemId,
    required super.userId,
    required super.nomorKlaim,
    required super.nikKlaim,
    required super.noHpKlaim,
    super.buktiFotoUrl,
    required super.status,
    required super.createdAt,
    super.barang,
  });

  factory ClaimModel.fromJson(Map<String, dynamic> json) {
    return ClaimModel(
      id: json['id']?.toString() ?? '',
      itemId: json['item_id']?.toString() ?? '',
      userId: json['user_id']?.toString() ?? '',
      nomorKlaim: json['nomor_klaim'] ?? '',
      nikKlaim: json['nik_klaim'] ?? '',
      noHpKlaim: json['no_hp_klaim'] ?? '',
      buktiFotoUrl: json['bukti_foto_url'],
      status: json['status_klaim'] ?? 'Menunggu Konfirmasi',
      createdAt: json['created_at'] ?? '',
      barang: json['found_items'] != null
          ? BarangModel.fromJson(json['found_items']).toEntity()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id.isNotEmpty) 'id': id,
      'item_id': itemId,
      'user_id': userId,
      'nomor_klaim': nomorKlaim,
      'nik_klaim': nikKlaim,
      'no_hp_klaim': noHpKlaim,
      'bukti_foto_url': buktiFotoUrl,
      'status_klaim': status,
    };
  }
}
