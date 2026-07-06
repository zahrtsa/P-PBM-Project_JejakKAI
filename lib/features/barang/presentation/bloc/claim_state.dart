import 'package:equatable/equatable.dart';
import 'package:jejakkai/global_libraries.dart';

abstract class ClaimState extends Equatable {
  const ClaimState();

  @override
  List<Object?> get props => [];
}

class ClaimInitial extends ClaimState {}

class ClaimLoading extends ClaimState {}

class RiwayatKlaimLoaded extends ClaimState {
  final List<Map<String, dynamic>> riwayat;
  const RiwayatKlaimLoaded(this.riwayat);

  @override
  List<Object?> get props => [riwayat];
}

class AllKlaimMasukLoaded extends ClaimState {
  final List<ClaimEntity> klaimList;
  const AllKlaimMasukLoaded(this.klaimList);

  @override
  List<Object?> get props => [klaimList];
}

class SubmitClaimSuccess extends ClaimState {}

class UpdateStatusKlaimSuccess extends ClaimState {}

class ClaimError extends ClaimState {
  final String message;
  const ClaimError(this.message);

  @override
  List<Object?> get props => [message];
}
