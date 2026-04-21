part of 'room_bloc.dart';

abstract class RoomState extends Equatable {
  @override
  List<Object?> get props => [];
}

class TryToGetRoomsState extends RoomState {}

class TryToAddRoomState extends RoomState {}

class SuccessToGetRoomsState extends RoomState {
  final List<ChatRoomEntity> rooms;

  SuccessToGetRoomsState(this.rooms);

  List<Object?> get props => [rooms];
}

class SuccessToAddRoomState extends RoomState {
  final String roomId;

  SuccessToAddRoomState(this.roomId);

  List<Object?> get props => [roomId];
}
