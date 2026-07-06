import 'package:jejakkai/global_libraries.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetCurrentUserUsecase getCurrentUserUsecase;
  final LogoutUsecase logoutUsecase;

  ProfileBloc({
    required this.getCurrentUserUsecase,
    required this.logoutUsecase,
  }) : super(ProfileInitialState()) {
    on<LoadProfileEvent>(_onLoadProfile);
    on<LogoutEvent>(_onLogout);
  }

  Future<void> _onLoadProfile(
    LoadProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoadingState());
    try {
      final user = await getCurrentUserUsecase();
      emit(ProfileLoadedState(user));
    } catch (e) {
      emit(ProfileErrorState(e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> _onLogout(LogoutEvent event, Emitter<ProfileState> emit) async {
    emit(ProfileLoadingState());
    try {
      await logoutUsecase();
      emit(ProfileLogoutSuccessState());
    } catch (e) {
      emit(ProfileErrorState(e.toString().replaceAll('Exception: ', '')));
    }
  }
}
