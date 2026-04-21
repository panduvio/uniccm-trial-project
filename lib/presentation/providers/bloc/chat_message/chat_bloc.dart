import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pandu_project/dependency_injection.dart';
import 'package:pandu_project/domain/entities/chat_message_entity.dart';
import 'package:pandu_project/domain/usecases/message/get_all_chat_message_usecase.dart';
import 'package:pandu_project/domain/usecases/message/post_chat_usecase.dart';

part 'chat_event.dart';
part 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  ChatBloc() : super(TryToGetChats()) {
    on<GetChats>(_getChats);
    on<PostChat>(_postChat);
  }

  Future<void> _getChats(GetChats event, Emitter<ChatState> emit) async {
    try {
      emit(TryToGetChats());
      final chats = await sl<GetAllChatMessageUsecase>().execute(
        event.chatRoomId,
      );
      emit(SuccesToGetChats(chats));
    } catch (e) {
      throw Exception('Failed to Get Chats with exception: $e');
    }
  }

  Future<void> _postChat(PostChat event, Emitter<ChatState> emit) async {
    try {
      emit(TryToGetChats());
      await sl<PostChatUsecase>().execute(event.chat);
      add(GetChats(event.chat.chatRoomId));
    } catch (e) {
      throw Exception('Failed to Post Chats with exception: $e');
    }
  }
}
