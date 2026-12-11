import 'package:chat_app/config/base_response/base_response.dart';
import 'package:chat_app/config/base_state/base_state.dart';
import 'package:chat_app/features/chat/domain/use_cases/logout_use_case.dart';
import 'package:chat_app/features/home/domain/entities/room_entity.dart';
import 'package:chat_app/features/home/domain/use_cases/create_room_use_case.dart';
import 'package:chat_app/features/home/domain/use_cases/get_rooms_use_case.dart';
import 'package:chat_app/features/home/presentation/view_model/rooms_events.dart';
import 'package:chat_app/features/home/presentation/view_model/rooms_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
@injectable
class RoomsViewModel extends Cubit<RoomsStates> {
  final GetRoomsUseCase _getRoomsUseCase;
  final CreateRoomUseCase _createRoomUseCase;
  final LogoutUseCase _logoutUseCase;
  RoomsViewModel(
    this._getRoomsUseCase,
    this._createRoomUseCase,
    this._logoutUseCase
  ) : super(RoomsStates());

  void doIntent(RoomsEvents event) {
    switch (event) {
      case GetRoomsEvent():
        _getRooms();
      case CreateRoomEvent():
        _createRoom(event);
      case SelectCategoryEvent():
        _selectCategoryEvent(event);
      case LogoutEvent():
        _logout();
    }
  }

  Future<void> _getRooms() async {
    emit(state.copyWith(
      roomsState: BaseState<List<RoomEntity>>(
        isLoading: true,
      ),
    ));

    final res = await _getRoomsUseCase.call();

    switch (res) {
      case SuccessResponse<List<RoomEntity>>():
        emit(state.copyWith(
          roomsState: BaseState<List<RoomEntity>>(
            isLoading: false,
            data: res.data,
          ),
        ));
      case ErrorResponse<List<RoomEntity>>():
        emit(state.copyWith(
          roomsState: BaseState<List<RoomEntity>>(
            isLoading: false,
            errorMessage: res.error.toString(),
          ),
        ));
    }
  }

  Future<void> _createRoom(CreateRoomEvent event) async {
    emit(state.copyWith(
      createRoomState: BaseState<RoomEntity>(
        isLoading: true,
      ),
    ));

    final res = await _createRoomUseCase.call(
      name: event.name,
      description: event.description,
      categoryId: event.categoryId,
    );

    switch (res) {
      case SuccessResponse<RoomEntity>():
        emit(state.copyWith(
          createRoomState: BaseState<RoomEntity>(
            isLoading: false,
            data: res.data,
          ),
        ));
      case ErrorResponse<RoomEntity>():
        emit(state.copyWith(
          createRoomState: BaseState<RoomEntity>(
            isLoading: false,
            errorMessage: res.error.toString(),
          ),
        ));
    }
  }

  void _selectCategoryEvent(SelectCategoryEvent event) {
    emit(state.copyWith(
      selectedCategory: event.category,
    ));
  }
  Future<void> _logout() async {
    final res = await _logoutUseCase.call();
    if (res is SuccessResponse<void>) {
      emit(state.copyWith(logoutSucceeded: true));   
    } else if (res is ErrorResponse<void>) {
      emit(state.copyWith(logoutError: res.error.toString()));
    }
  }
}