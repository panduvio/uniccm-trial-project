import 'package:pandu_project/domain/entities/user_entity.dart';
import 'package:pandu_project/domain/repositories/user_repository.dart';

class GetAllUsersUsecase {
  final UserRepository repository;

  GetAllUsersUsecase(this.repository);

  Future<List<UserEntity>> execute() async {
    final users = await repository.getAllUsers();
    return users;
  }
}
