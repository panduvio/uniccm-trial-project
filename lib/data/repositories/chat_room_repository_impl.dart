import 'package:pandu_project/data/models/chat_room_model.dart';
import 'package:pandu_project/data/sources/chat_room_hive.dart';
import 'package:pandu_project/domain/entities/chat_room_entity.dart';
import 'package:pandu_project/domain/repositories/chat_room_repository.dart';

class ChatRoomRepositoryImpl implements ChatRoomRepository {
  final ChatRoomHive _chatRoomHive;

  ChatRoomRepositoryImpl(this._chatRoomHive);

  @override
  Future<String> addChatRoom(ChatRoomEntity chat) async {
    final chatRoomModel = ChatRoomModel.fromEntity(chat);
    final response = await _chatRoomHive.addChatRoom(chatRoomModel);
    return response;
  }

  @override
  Future<List<ChatRoomEntity>> getAllChatRooms(String username) async {
    final rooms = await _chatRoomHive.getAllChatRooms(username);
    return rooms.map((model) => model.toEntity()).toList();
  }

  @override
  Future<ChatRoomEntity> getChatRoomByName(ChatRoomEntity chat) async {
    final roomModel = ChatRoomModel.fromEntity(chat);
    final room = await _chatRoomHive.getChatRoomByName(roomModel);
    return room.toEntity();
  }
}
