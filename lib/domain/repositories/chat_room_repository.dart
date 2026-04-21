import 'package:pandu_project/domain/entities/chat_room_entity.dart';

abstract class ChatRoomRepository {
  Future<List<ChatRoomEntity>> getAllChatRooms(String userId);
  Future<ChatRoomEntity> getChatRoomByName(ChatRoomEntity chat);
  Future<String> addChatRoom(ChatRoomEntity chat);
}
