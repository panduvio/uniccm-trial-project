import 'package:hive_flutter/hive_flutter.dart';
import 'package:pandu_project/domain/entities/chat_room_entity.dart';

part 'chat_room_model.g.dart';

@HiveType(typeId: 2)
class ChatRoomModel {
  @HiveField(0)
  final String roomId;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String senderName;

  ChatRoomModel({
    required this.roomId,
    required this.name,
    required this.senderName,
  });

  ChatRoomEntity toEntity() {
    return ChatRoomEntity(roomId: roomId, name: name, senderName: senderName);
  }

  factory ChatRoomModel.fromEntity(ChatRoomEntity chatRoom) {
    return ChatRoomModel(
      roomId: chatRoom.roomId,
      name: chatRoom.name,
      senderName: chatRoom.senderName,
    );
  }

  ChatRoomModel copyWith({String? roomId, String? name, String? senderName}) {
    return ChatRoomModel(
      roomId: roomId ?? this.roomId,
      name: name ?? this.name,
      senderName: senderName ?? this.senderName,
    );
  }
}
