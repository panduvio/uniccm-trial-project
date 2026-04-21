import 'package:hive_flutter/hive_flutter.dart';
import 'package:pandu_project/domain/entities/user_entity.dart';

part 'user_model.g.dart';

@HiveType(typeId: 1)
class UserModel {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String name;
  
  @HiveField(2)
  final String username;
  
  @HiveField(3)
  final String password;

  UserModel({
    required this.id,
    required this.name,
    required this.username,
    required this.password,
  });

  UserEntity toEntity(){
    return UserEntity(id: id, name: name, username: username, password: password);
  }

  factory UserModel.fromEntity(UserEntity user){
    return UserModel(id: user.id, name: user.name, username: user.username, password: user.password);
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? username,
    String? password,}
  ){
    return UserModel(id: id?? this.id, name: name?? this.name, username: username?? this.username, password: password?? this.password);
  }
}