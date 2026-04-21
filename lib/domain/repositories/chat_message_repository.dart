import 'package:pandu_project/domain/entities/chat_message_entity.dart';

abstract class ChatMessageRepository {
  Future<List<ChatMessageEntity>> getAllChatMessage(String chatRoomId);
  Future<void> postChat(ChatMessageEntity chat);
}
