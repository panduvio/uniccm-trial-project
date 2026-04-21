import 'package:pandu_project/domain/entities/chat_room_entity.dart';
import 'package:pandu_project/domain/repositories/chat_room_repository.dart';

class AddChatRoomUsecase {
  final ChatRoomRepository repository;

  AddChatRoomUsecase(this.repository);

  Future<String> execute(ChatRoomEntity chat) async {
    final roomId = await repository.addChatRoom(chat);
    if (roomId == 'exist') {
      final chatRoomId = await repository.getChatRoomByName(chat);
      return chatRoomId.roomId;
    }
    return roomId;
  }
}
