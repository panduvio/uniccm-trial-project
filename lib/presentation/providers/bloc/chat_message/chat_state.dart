part of 'chat_bloc.dart';

abstract class ChatState extends Equatable {
  @override
  List<Object?> get props => [];
}

class TryToGetChats extends ChatState {}

class TryToPostChats extends ChatState {}

class SuccesToGetChats extends ChatState {
  final List<ChatMessageEntity> chats;

  SuccesToGetChats(this.chats);

  List<Object?> get props => [chats];
}
