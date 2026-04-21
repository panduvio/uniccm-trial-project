import 'package:pandu_project/domain/entities/user_entity.dart';
import 'package:pandu_project/domain/repositories/user_repository.dart';

class GetUserDataUsecase {
  final UserRepository repository;

  GetUserDataUsecase(this.repository);

  Future<UserEntity> execute(String username) async {
    final user = await repository.getUserData(username);
    return user;
  }
}
