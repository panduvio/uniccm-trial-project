import 'package:pandu_project/domain/entities/chat_message_entity.dart';
import 'package:pandu_project/domain/repositories/chat_message_repository.dart';

class GetAllChatMessageUsecase {
  final ChatMessageRepository repository;

  GetAllChatMessageUsecase(this.repository);

  Future<List<ChatMessageEntity>> execute(String chatRoomId) async {
    final messages = await repository.getAllChatMessage(chatRoomId);
    return messages;
  }
}
