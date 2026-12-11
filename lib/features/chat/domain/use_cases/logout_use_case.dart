import 'package:chat_app/config/base_response/base_response.dart';
import 'package:chat_app/features/chat/domain/repositories/user_repo_contract.dart';
import 'package:injectable/injectable.dart';
@injectable
class LogoutUseCase {
  final UserRepoContract _repoContract;
  LogoutUseCase(this._repoContract);
  Future<BaseResponse<void>> call(){
    return _repoContract.logout();
  }
}