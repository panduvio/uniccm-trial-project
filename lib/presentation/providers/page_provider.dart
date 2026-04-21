import 'package:flutter/material.dart';
import 'package:pandu_project/domain/entities/user_entity.dart';

class PageProvider extends ChangeNotifier {
  UserEntity _activeUser = UserEntity(
    id: '',
    name: '',
    username: '',
    password: '',
  );

  UserEntity get activeUser => _activeUser;

  void setUser(UserEntity user) {
    _activeUser = user;
    notifyListeners();
  }
}
