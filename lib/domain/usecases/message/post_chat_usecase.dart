import 'package:pandu_project/domain/entities/chat_message_entity.dart';
import 'package:pandu_project/domain/repositories/chat_message_repository.dart';

class PostChatUsecase {
  final ChatMessageRepository repository;

  PostChatUsecase(this.repository);

  Future<void> execute(ChatMessageEntity chat)async{
    await repository.postChat(chat);
  }
}