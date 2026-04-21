import 'package:pandu_project/domain/entities/chat_room_entity.dart';
import 'package:pandu_project/domain/repositories/chat_room_repository.dart';

class GetAllChatRoomsUsecase {
  final ChatRoomRepository repository;

  GetAllChatRoomsUsecase(this.repository);

  Future<List<ChatRoomEntity>> execute(String username) async {
    final chatRooms = await repository.getAllChatRooms(username);
    return chatRooms;
  }
}
