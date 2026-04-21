class ChatMessageEntity {
  final String id;
  final String chatRoomId;
  final String userId;
  final String message;
  final DateTime timestamp;

  ChatMessageEntity({
    required this.id,
    required this.chatRoomId,
    required this.userId,
    required this.message,
    required this.timestamp,
  });
}