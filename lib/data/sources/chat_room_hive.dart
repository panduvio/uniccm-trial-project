import 'package:hive_flutter/adapters.dart';
import 'package:pandu_project/data/models/chat_room_model.dart';
import 'package:uuid/uuid.dart';

abstract class ChatRoomHive {
  Future<List<ChatRoomModel>> getAllChatRooms(String username);
  Future<ChatRoomModel> getChatRoomByName(ChatRoomModel chat);
  Future<String> addChatRoom(ChatRoomModel chatRoom);
}

class ChatRoomHiveImpl implements ChatRoomHive {
  final Box<ChatRoomModel> _chatRoomBox;

  ChatRoomHiveImpl(this._chatRoomBox);

  @override
  Future<String> addChatRoom(ChatRoomModel chatRoom) async {
    try {
      final bool roomExists = _chatRoomBox.values.any((room) {
        final matchA =
            room.senderName == chatRoom.senderName &&
            room.name == chatRoom.name;
        final matchB =
            room.senderName == chatRoom.name &&
            room.name == chatRoom.senderName;
        return matchA || matchB;
      });

      if (roomExists) return 'exist';

      final uuid = Uuid();
      final uid = uuid.v1();
      await _chatRoomBox.put(uid, chatRoom.copyWith(roomId: uid));

      return uid;
    } catch (e) {
      throw Exception('Failed to add chat room with exception: $e');
    }
  }

  @override
  Future<List<ChatRoomModel>> getAllChatRooms(String username) async {
    try {
      final chatRooms = await _chatRoomBox.values
          .cast<ChatRoomModel>()
          .where((room) => room.senderName == username || room.name == username)
          .toList();
      return chatRooms;
    } catch (e) {
      throw Exception('Failed to get chat rooms with exception: $e');
    }
  }

  @override
  Future<ChatRoomModel> getChatRoomByName(ChatRoomModel chat) async {
    try {
      final chatRoom = await _chatRoomBox.values.firstWhere((room) {
        final matchA =
            room.senderName == chat.senderName && room.name == chat.name;
        final matchB =
            room.senderName == chat.name && room.name == chat.senderName;
        return matchA || matchB;
      });
      return chatRoom;
    } catch (e) {
      throw Exception('Failed to get chat rooms with exception: $e');
    }
  }
}
