import 'package:jejakkai/global_libraries.dart';

class ClaimEntity extends Equatable {
  final String id;
  final String itemId;
  final String userId;
  final String nomorKlaim;
  final String nikKlaim;
  final String noHpKlaim;
  final String? buktiFotoUrl;
  final String status;
  final String createdAt;
  final BarangEntity? barang;

  const ClaimEntity({
    required this.id,
    required this.itemId,
    required this.userId,
    required this.nomorKlaim,
    required this.nikKlaim,
    required this.noHpKlaim,
    this.buktiFotoUrl,
    required this.status,
    required this.createdAt,
    this.barang,
  });

  @override
  List<Object?> get props => [
    id,
    itemId,
    userId,
    nomorKlaim,
    nikKlaim,
    noHpKlaim,
    buktiFotoUrl,
    status,
    createdAt,
    barang,
  ];
}
