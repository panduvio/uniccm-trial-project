part of 'room_bloc.dart';

@immutable
abstract class RoomEvent {}

class GetRooms extends RoomEvent {
  final String username;

  GetRooms(this.username);
}

class AddRoom extends RoomEvent {
  final ChatRoomEntity room;

  AddRoom(this.room);
}
