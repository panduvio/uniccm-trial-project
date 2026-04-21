part of 'chat_bloc.dart';

@immutable
abstract class ChatEvent {}

class GetChats extends ChatEvent {
  final String chatRoomId;

  GetChats(this.chatRoomId);
}

class PostChat extends ChatEvent {
  final ChatMessageEntity chat;

  PostChat(this.chat);
}
