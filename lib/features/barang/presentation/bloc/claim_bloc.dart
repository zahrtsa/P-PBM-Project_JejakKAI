import 'package:jejakkai/global_libraries.dart';

class ClaimBloc extends Bloc<ClaimEvent, ClaimState> {
  final GetRiwayatKlaimUseCase getRiwayatKlaimUseCase;
  final GetAllKlaimMasukUseCase getAllKlaimMasukUseCase;
  final UpdateStatusKlaimUseCase updateStatusKlaimUseCase;
  final SubmitClaimUseCase submitClaimUseCase;

  ClaimBloc({
    required this.getRiwayatKlaimUseCase,
    required this.getAllKlaimMasukUseCase,
    required this.updateStatusKlaimUseCase,
    required this.submitClaimUseCase,
  }) : super(ClaimInitial()) {
    on<FetchRiwayatKlaimEvent>((event, emit) async {
      emit(ClaimLoading());
      try {
        final result = await getRiwayatKlaimUseCase();
        emit(RiwayatKlaimLoaded(result));
      } catch (e) {
        emit(ClaimError(e.toString()));
      }
    });

    on<FetchAllKlaimMasukEvent>((event, emit) async {
      emit(ClaimLoading());
      try {
        final result = await getAllKlaimMasukUseCase();
        emit(AllKlaimMasukLoaded(result));
      } catch (e) {
        emit(ClaimError(e.toString()));
      }
    });

    on<SubmitClaimEvent>((event, emit) async {
      emit(ClaimLoading());
      try {
        await submitClaimUseCase(
          itemId: event.itemId,
          nikKlaim: event.nikKlaim,
          noHpKlaim: event.noHpKlaim,
          fotoBukti: event.fotoBukti,
        );
        emit(SubmitClaimSuccess());
      } catch (e) {
        emit(ClaimError(e.toString()));
      }
    });

    on<UpdateStatusKlaimEvent>((event, emit) async {
      emit(ClaimLoading());
      try {
        await updateStatusKlaimUseCase(event.claimId, event.status);
        emit(UpdateStatusKlaimSuccess());
        add(FetchAllKlaimMasukEvent());
      } catch (e) {
        emit(ClaimError(e.toString()));
      }
    });
  }
}
