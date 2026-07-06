import 'package:jejakkai/global_libraries.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class LoadProfileEvent extends ProfileEvent {}

class LogoutEvent extends ProfileEvent {}
