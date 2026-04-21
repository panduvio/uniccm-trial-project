import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pandu_project/dependency_injection.dart';
import 'package:pandu_project/domain/entities/chat_room_entity.dart';
import 'package:pandu_project/domain/usecases/chat_room/add_chat_room_usecase.dart';
import 'package:pandu_project/domain/usecases/chat_room/get_all_chat_rooms_usecase.dart';

part 'room_event.dart';
part 'room_state.dart';

class RoomBloc extends Bloc<RoomEvent, RoomState> {
  RoomBloc() : super(TryToGetRoomsState()) {
    on<GetRooms>(_getRooms);
    on<AddRoom>(_addRoom);
  }

  Future<void> _getRooms(GetRooms event, Emitter<RoomState> emit) async {
    try {
      emit(TryToGetRoomsState());
      final rooms = await sl<GetAllChatRoomsUsecase>().execute(event.username);
      emit(SuccessToGetRoomsState(rooms));
    } catch (e) {
      throw Exception('Failed to Get Room with exception: $e');
    }
  }

  Future<void> _addRoom(AddRoom event, Emitter<RoomState> emit) async {
    try {
      emit(TryToAddRoomState());
      print('success');
      final roomId = await sl<AddChatRoomUsecase>().execute(event.room);
      // add(GetRooms(event.room.senderName));
      emit(SuccessToAddRoomState(roomId));
    } catch (e) {
      throw Exception('Failed to Add Room with exception: $e');
    }
  }
}
