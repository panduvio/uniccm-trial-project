import 'package:pandu_project/domain/entities/user_entity.dart';

abstract class UserRepository {
  Future<String> userRegister(UserEntity user);
  Future<String> userLogin(String username, String password);
  Future<UserEntity> getUserData(String username);
  Future<List<UserEntity>> getAllUsers();
}
