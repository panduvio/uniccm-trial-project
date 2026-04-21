import 'package:pandu_project/domain/repositories/user_repository.dart';

class UserLoginUsecase {
  final UserRepository repository;

  UserLoginUsecase(this.repository);

  Future<String> execute(String username, String password)async{
    final response = await repository.userLogin(username, password);
    return response;
  }
}