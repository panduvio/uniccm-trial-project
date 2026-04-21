import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pandu_project/dependency_injection.dart';
import 'package:pandu_project/domain/entities/user_entity.dart';
import 'package:pandu_project/domain/usecases/user/get_all_users_usecase.dart';
import 'package:pandu_project/domain/usecases/user/get_user_data_usecase.dart';
import 'package:pandu_project/domain/usecases/user/user_login_usecase.dart';
import 'package:pandu_project/domain/usecases/user/user_register_usecase.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  UserBloc() : super(TryToGetDataState()) {
    on<GetUserData>(_getUserData);
    on<GetAllUsers>(_getAllUsers);
    on<UserLogin>(_userLogin);
    on<UserRegister>(_userRegister);
  }
  Future<void> _userRegister(
    UserRegister event,
    Emitter<UserState> emit,
  ) async {
    try {
      emit(TryToRegisterState());
      final message = await sl<UserRegisterUsecase>().execute(event.user);
      emit(SuccessToRegisterState(message));
    } catch (e) {
      throw Exception('Failed to Register with exception: $e');
    }
  }

  Future<void> _userLogin(UserLogin event, Emitter<UserState> emit) async {
    try {
      emit(TryToLoginState());
      final message = await sl<UserLoginUsecase>().execute(
        event.username,
        event.password,
      );
      if (message != 'success') {
        emit(
          SuccessToLoginState(
            UserEntity(id: '', name: '', username: '', password: ''),
            message,
          ),
        );
        return;
      }
      add(GetUserData(event.username, message));
    } catch (e) {
      throw Exception('Failed to Login with exception: $e');
    }
  }

  Future<void> _getUserData(GetUserData event, Emitter<UserState> emit) async {
    try {
      emit(TryToGetDataState());
      final user = await sl<GetUserDataUsecase>().execute(event.username);
      emit(SuccessToLoginState(user, event.message));
    } catch (e) {
      throw Exception('Failed to Get User Data with exception: $e');
    }
  }

  Future<void> _getAllUsers(GetAllUsers event, Emitter<UserState> emit) async {
    try {
      emit(TryToGetDataState());
      final users = await sl<GetAllUsersUsecase>().execute();
      emit(SuccessToGetAllDataState(users));
    } catch (e) {
      throw Exception('Failed to Register with exception: $e');
    }
  }
}
