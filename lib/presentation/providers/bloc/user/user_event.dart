part of 'user_bloc.dart';

@immutable
abstract class UserEvent {}

class UserRegister extends UserEvent {
  final UserEntity user;

  UserRegister(this.user);
}

class UserLogin extends UserEvent {
  final String username;
  final String password;

  UserLogin(this.username, this.password);
}

class GetUserData extends UserEvent {
  final String username;
  final String message;

  GetUserData(this.username, this.message);
}

class GetAllUsers extends UserEvent {}
