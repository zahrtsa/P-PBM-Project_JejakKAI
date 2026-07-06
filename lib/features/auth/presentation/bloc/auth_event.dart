import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthLoginPressed extends AuthEvent {
  final String email;
  final String password;
  final String selectedRole;

  const AuthLoginPressed({
    required this.email,
    required this.password,
    required this.selectedRole,
  });

  @override
  List<Object?> get props => [email, password, selectedRole];
}

class AuthRegisterPressed extends AuthEvent {
  final String email;
  final String password;
  final String namaLengkap;
  final String role;

  const AuthRegisterPressed({
    required this.email,
    required this.password,
    required this.namaLengkap,
    required this.role,
  });

  @override
  List<Object?> get props => [email, password, namaLengkap, role];
}
