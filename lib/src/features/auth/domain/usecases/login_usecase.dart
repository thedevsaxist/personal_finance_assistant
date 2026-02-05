import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:personal_finance_assistant/src/core/network/api_results.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/repo/auth_repo.dart';
import 'package:personal_finance_assistant/src/features/auth/data/repositories/auth_repo_impl.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/entities/request_entities/login_req_entity.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/entities/response_entities/login_res_entity.dart';

part 'login_usecase.g.dart';

class LoginUsecase {
  final AuthRepo _authRepo;

  LoginUsecase(this._authRepo);

  Future<ApiResults<LoginResEntity>> call(LoginReqEntity req) async {
    final result = await _authRepo.login(req);

    return result.when(
      success: (data) async {
        return ApiResults.success(data);
      },
      failure: (error) => ApiResults.failure(error),
    );
  }
}

@riverpod
FutureOr<LoginUsecase> loginUsecase(Ref ref) async => LoginUsecase(ref.watch(authRepoImplProvider.notifier));
