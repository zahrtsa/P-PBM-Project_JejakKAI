import 'package:jejakkai/global_libraries.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;

  AuthBloc({required this.loginUseCase, required this.registerUseCase})
    : super(AuthInitial()) {
    // 1. Handle Login Pressed
    on<AuthLoginPressed>((event, emit) async {
      emit(AuthLoading());
      try {
        final user = await loginUseCase.execute(
          email: event.email,
          password: event.password,
          selectedRole: event.selectedRole,
        );

        emit(AuthLoginSuccess(user));
      } on AuthException catch (e) {
        emit(AuthFailure(e.message));
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    });

    on<AuthRegisterPressed>((event, emit) async {
      emit(AuthLoading());
      try {
        await registerUseCase.execute(
          email: event.email,
          password: event.password,
          namaLengkap: event.namaLengkap,
          role: event.role,
        );
        emit(AuthRegisterSuccess());
      } on AuthException catch (e) {
        emit(AuthFailure(e.message));
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    });
  }
}
