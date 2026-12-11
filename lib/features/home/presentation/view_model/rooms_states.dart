import 'package:chat_app/config/base_state/base_state.dart';
import 'package:chat_app/features/home/domain/entities/category_entity.dart';
import 'package:chat_app/features/home/domain/entities/room_entity.dart';

class RoomsStates {
  BaseState<List<RoomEntity>>? roomsState;
  BaseState<RoomEntity>? createRoomState;
  CategoryEntity? selectedCategory;
  final bool logoutSucceeded;              
  final String? logoutError;  
  RoomsStates({this.roomsState,this.createRoomState,this.selectedCategory,this.logoutSucceeded=false,this.logoutError}); 
  RoomsStates copyWith({
    BaseState<List<RoomEntity>>? roomsState,
    BaseState<RoomEntity>? createRoomState,
    CategoryEntity? selectedCategory,
    bool? logoutSucceeded,
    String? logoutError
  }){
    return RoomsStates(
      roomsState: roomsState ?? this.roomsState,
      createRoomState: createRoomState ?? this.createRoomState,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      logoutSucceeded: logoutSucceeded ?? this.logoutSucceeded,
      logoutError: logoutError ?? this.logoutError,
    );
  }
}