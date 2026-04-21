import 'package:pandu_project/domain/entities/chat_room_entity.dart';
import 'package:pandu_project/domain/repositories/chat_room_repository.dart';

class GetChatRoomByNameUsecase {
  final ChatRoomRepository repository;

  GetChatRoomByNameUsecase(this.repository);

  Future<ChatRoomEntity> execute(ChatRoomEntity chat) async {
    final room = await repository.getChatRoomByName(chat);
    return room;
  }
}
