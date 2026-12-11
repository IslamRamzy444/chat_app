import 'package:chat_app/app/presentation/view_model/app_events.dart';
import 'package:chat_app/app/presentation/view_model/app_states.dart';
import 'package:chat_app/config/base_response/base_response.dart';
import 'package:chat_app/features/chat/domain/entities/user_entity.dart';
import 'package:chat_app/features/chat/domain/use_cases/get_current_user_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class AppViewModel extends Cubit<AppStates> {
  final GetCurrentUserUseCase _getCurrentUserUseCase;

  AppViewModel(this._getCurrentUserUseCase) : super(const AppStates());

  void doIntent(AppEvents event) {
    switch (event) {
      case CheckAuthEvent():
        _checkAuth();
    }
  }

  Future<void> _checkAuth() async {
    emit(const AppStates(status: AppStatus.checking));
    final res = await _getCurrentUserUseCase.call();
    if (isClosed) return;
    switch (res) {
      case SuccessResponse<UserEntity>():
        emit(const AppStates(status: AppStatus.authenticated));
      case ErrorResponse<UserEntity>():
        emit(const AppStates(status: AppStatus.unauthenticated));
    }
  }
}