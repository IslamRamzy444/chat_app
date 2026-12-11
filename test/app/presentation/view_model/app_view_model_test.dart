import 'package:chat_app/app/presentation/view_model/app_events.dart';
import 'package:chat_app/app/presentation/view_model/app_states.dart';
import 'package:chat_app/app/presentation/view_model/app_view_model.dart';
import 'package:chat_app/config/base_response/base_response.dart';
import 'package:chat_app/features/chat/domain/entities/user_entity.dart';
import 'package:chat_app/features/chat/domain/use_cases/get_current_user_use_case.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:test/test.dart';

import 'app_view_model_test.mocks.dart';

@GenerateMocks([GetCurrentUserUseCase])
void main() {
  late AppViewModel appViewModel;
  late MockGetCurrentUserUseCase mockGetCurrentUserUseCase;
  setUp(() {
    provideDummy<BaseResponse<UserEntity>>(SuccessResponse<UserEntity>(data: UserEntity(id: '1', email: 'email1', name: 'name1')));
    mockGetCurrentUserUseCase=MockGetCurrentUserUseCase();
    appViewModel=AppViewModel(mockGetCurrentUserUseCase);
  },);
  tearDown(() {
    appViewModel.close();
  },);
  group('app view model test cases', () {
    test('success case with success response', () {
      final dummyCurrentUser=UserEntity(id: '1', email: 'email1', name: 'name1');
      when(mockGetCurrentUserUseCase.call()).thenAnswer((_) async=> SuccessResponse<UserEntity>(data: dummyCurrentUser),);
      expectLater(
        appViewModel.stream, 
        emitsInOrder([
          predicate<AppStates>(
            (p0) => p0.status==AppStatus.checking,
          ),
          predicate<AppStates>(
            (p0) => p0.status==AppStatus.authenticated,
          )
        ])
      );
      appViewModel.doIntent(CheckAuthEvent());
    },);
    test('failure case with error response',() {
      final dummyException=Exception('Network failure');
      when(mockGetCurrentUserUseCase.call()).thenAnswer((_) async=> ErrorResponse<UserEntity>(error: dummyException),);
      expectLater(
        appViewModel.stream, 
        emitsInOrder([
          predicate<AppStates>(
            (p0) => p0.status==AppStatus.checking,
          ),
          predicate<AppStates>(
            (p0) => p0.status==AppStatus.unauthenticated,
          )
        ])
      );
      appViewModel.doIntent(CheckAuthEvent());
    },);
  },);
}