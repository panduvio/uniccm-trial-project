import 'package:hive_flutter/hive_flutter.dart';
import 'package:pandu_project/data/models/chat_message_model.dart';
import 'package:uuid/uuid.dart';

abstract class ChatMessageHive {
  Future<List<ChatMessageModel>> getAllChatMessage(String chatRoomId);
  Future<void> postChat(ChatMessageModel chat);
}

class ChatMessageHiveImpl implements ChatMessageHive {
  final Box<ChatMessageModel> _chatMessageBox;

  ChatMessageHiveImpl(this._chatMessageBox);

  @override
  Future<List<ChatMessageModel>> getAllChatMessage(String chatRoomId) async {
    try {
      final chats = await _chatMessageBox.values
          .cast<ChatMessageModel>()
          .where((chat) => chat.chatRoomId == chatRoomId)
          .toList();
      return chats;
    } catch (e) {
      throw Exception('Failed to add chat room with exception: $e');
    }
  }

  @override
  Future<void> postChat(ChatMessageModel chat) async {
    try {
      final uuid = Uuid();
      final uid = uuid.v1();
      await _chatMessageBox.put(uid, chat.copyWith(chatId: uid));
    } catch (e) {
      throw Exception('Failed to add chat room with exception: $e');
    }
  }
}
