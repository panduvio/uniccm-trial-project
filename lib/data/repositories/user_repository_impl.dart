import 'package:pandu_project/data/models/user_model.dart';
import 'package:pandu_project/data/sources/user_hive.dart';
import 'package:pandu_project/domain/entities/user_entity.dart';
import 'package:pandu_project/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final UserHive _userHive;

  UserRepositoryImpl(this._userHive);

  @override
  Future<String> userLogin(String username, String password) async {
    final response = await _userHive.userLogin(username, password);
    return response;
  }

  @override
  Future<String> userRegister(UserEntity user) async {
    final userModel = UserModel.fromEntity(user);
    final response = await _userHive.userRegister(userModel);
    return response;
  }

  @override
  Future<UserEntity> getUserData(String username) async {
    final user = await _userHive.getUserData(username);
    return user.toEntity();
  }

  @override
  Future<List<UserEntity>> getAllUsers() async {
    final users = await _userHive.getAllUsers();
    return users.map((model) => model.toEntity()).toList();
  }
}
