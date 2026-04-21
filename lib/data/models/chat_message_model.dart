import 'package:hive_flutter/hive_flutter.dart';
import 'package:pandu_project/domain/entities/chat_message_entity.dart';

part 'chat_message_model.g.dart';

@HiveType(typeId: 3)
class ChatMessageModel {
  @HiveField(0)
  final String chatId;

  @HiveField(1)
  final String chatRoomId;

  @HiveField(2)
  final String userId;

  @HiveField(3)
  final String message;

  @HiveField(4)
  final DateTime timestamp;

  ChatMessageModel({
    required this.chatId,
    required this.chatRoomId,
    required this.userId,
    required this.message,
    required this.timestamp,
  });

  ChatMessageEntity toEntity() {
    return ChatMessageEntity(
      id: chatId,
      chatRoomId: chatRoomId,
      userId: userId,
      message: message,
      timestamp: timestamp,
    );
  }

  factory ChatMessageModel.fromEntity(ChatMessageEntity chat) {
    return ChatMessageModel(
      chatId: chat.id,
      chatRoomId: chat.chatRoomId,
      userId: chat.userId,
      message: chat.message,
      timestamp: chat.timestamp,
    );
  }

  ChatMessageModel copyWith({
    String? chatId,
    String? chatRoomId,
    String? userId,
    String? message,
    DateTime? timestamp,
  }) {
    return ChatMessageModel(
      chatId: chatId ?? this.chatId,
      chatRoomId: chatRoomId ?? this.chatRoomId,
      userId: userId ?? this.userId,
      message: message ?? this.message,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
