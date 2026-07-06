import 'dart:io';
import 'package:equatable/equatable.dart';

abstract class ClaimEvent extends Equatable {
  const ClaimEvent();

  @override
  List<Object?> get props => [];
}

class FetchRiwayatKlaimEvent extends ClaimEvent {}

class FetchAllKlaimMasukEvent extends ClaimEvent {}

class SubmitClaimEvent extends ClaimEvent {
  final String itemId;
  final String nikKlaim;
  final String noHpKlaim;
  final File fotoBukti;

  const SubmitClaimEvent({
    required this.itemId,
    required this.nikKlaim,
    required this.noHpKlaim,
    required this.fotoBukti,
  });

  @override
  List<Object?> get props => [itemId, nikKlaim, noHpKlaim, fotoBukti];
}

class UpdateStatusKlaimEvent extends ClaimEvent {
  final String claimId;
  final String status;

  const UpdateStatusKlaimEvent({required this.claimId, required this.status});

  @override
  List<Object?> get props => [claimId, status];
}
