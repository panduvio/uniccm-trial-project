part of 'user_bloc.dart';

abstract class UserState extends Equatable {
  @override
  List<Object?> get props => [];
}

class TryToRegisterState extends UserState {}

class TryToLoginState extends UserState {}

class TryToGetDataState extends UserState {}

class SuccessToRegisterState extends UserState {
  final String message;

  SuccessToRegisterState(this.message);

  List<Object?> get props => [message];
}

class SuccessToLoginState extends UserState {
  final UserEntity user;
  final String message;

  SuccessToLoginState(this.user, this.message);

  List<Object?> get props => [user, message];
}

class SuccessToGetDataState extends UserState {
  final UserEntity user;
  final String message;

  SuccessToGetDataState(this.user, this.message);

  List<Object?> get props => [user, message];
}

class SuccessToGetAllDataState extends UserState {
  final List<UserEntity> users;

  SuccessToGetAllDataState(this.users);

  List<Object?> get props => [users];
}
