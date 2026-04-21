import 'package:pandu_project/domain/entities/user_entity.dart';
import 'package:pandu_project/domain/repositories/user_repository.dart';

class UserRegisterUsecase {
  final UserRepository repository;

  UserRegisterUsecase(this.repository);

  Future<String> execute(UserEntity user)async{
    final response = await repository.userRegister(user);
    return response;
  }
}