import 'package:chat_app/config/base_response/base_response.dart';
import 'package:chat_app/features/chat/data/repositories/user_repo_impl.dart';
import 'package:chat_app/features/chat/domain/use_cases/logout_use_case.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:test/test.dart';

import 'logout_use_case_test.mocks.dart';
@GenerateMocks([UserRepoImpl])
void main() {
  provideDummy<BaseResponse<void>>(SuccessResponse<void>(data: null),);
  late LogoutUseCase logoutUseCase;
  late MockUserRepoImpl mockUserRepoImpl;
  setUp(() {
    mockUserRepoImpl=MockUserRepoImpl();
    logoutUseCase=LogoutUseCase(mockUserRepoImpl);
  },);
  group('LogoutUseCase test cases', () {
    test('success case with success response', () async{
      when(mockUserRepoImpl.logout()).thenAnswer(
        (_) async => SuccessResponse<void>(data: null),
      );
      final result = await logoutUseCase.call();
      expect(result, isA<SuccessResponse<void>>());
      verify(mockUserRepoImpl.logout()).called(1);
      verifyNoMoreInteractions(mockUserRepoImpl);
    },);
    test('failure case with error response', () async{
      final dummyException = Exception('Logout failed');
      when(mockUserRepoImpl.logout()).thenAnswer(
        (_) async => ErrorResponse<void>(error: dummyException),
      );
      final result = await logoutUseCase.call();
      expect(result, isA<ErrorResponse<void>>());
      expect((result as ErrorResponse).error, dummyException);
      verify(mockUserRepoImpl.logout()).called(1);
      verifyNoMoreInteractions(mockUserRepoImpl);
    },);
  },);
}