import 'package:pandu_project/data/models/chat_message_model.dart';
import 'package:pandu_project/data/sources/chat_message_hive.dart';
import 'package:pandu_project/domain/entities/chat_message_entity.dart';
import 'package:pandu_project/domain/repositories/chat_message_repository.dart';

class ChatMessageRepositoryImpl implements ChatMessageRepository {
  final ChatMessageHive _chatMessageHive;

  ChatMessageRepositoryImpl(this._chatMessageHive);

  @override
  Future<List<ChatMessageEntity>> getAllChatMessage(String chatRoomId) async {
    final chats = await _chatMessageHive.getAllChatMessage(chatRoomId);
    return chats.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> postChat(ChatMessageEntity chat) async {
    final chatModel = ChatMessageModel.fromEntity(chat);
    await _chatMessageHive.postChat(chatModel);
  }
}
