import 'package:hive_flutter/adapters.dart';
import 'package:pandu_project/data/models/user_model.dart';
import 'package:uuid/uuid.dart';

abstract class UserHive {
  Future<String> userRegister(UserModel user);
  Future<String> userLogin(String username, String password);
  Future<UserModel> getUserData(String username);
  Future<List<UserModel>> getAllUsers();
}

class UserHiveImpl implements UserHive {
  final Box<UserModel> _userBox;

  UserHiveImpl(this._userBox);

  @override
  Future<String> userLogin(String username, String password) async {
    try {
      print('here1');
      if (!_userBox.containsKey(username)) {
        print('here2');
        return 'Incorrect Username';
      }

      print('here5');
      final UserModel? user = await _userBox.get(username);

      if (user!.password != password) {
        print('here3');
        return 'Incorrect Password';
      }
      print('here4');

      return 'success';
    } catch (e) {
      throw Exception('Failed to login with exception: $e');
    }
  }

  @override
  Future<String> userRegister(UserModel user) async {
    try {
      if (_userBox.containsKey(user.name)) {
        return 'User with this username has already exist';
      }

      final uuid = Uuid();
      final uid = uuid.v1();

      await _userBox.put(user.username, user.copyWith(id: uid));
      return 'Sign up success';
    } catch (e) {
      throw Exception('Failed to register with exception: $e');
    }
  }

  @override
  Future<UserModel> getUserData(String username) async {
    try {
      final user = await _userBox.get(username);
      return user!;
    } catch (e) {
      throw Exception('Failed to get user data with exception: $e');
    }
  }

  @override
  Future<List<UserModel>> getAllUsers() async {
    try {
      final users = _userBox.values.toList().cast<UserModel>();
      return users;
    } catch (e) {
      throw Exception('Failed to get all user data with exception: $e');
    }
  }
}
