import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:personal_finance_assistant/src/core/network/api_results.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/entities/request_entities/refresh_token_req_entity.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/entities/response_entities/refresh_token_res_entity.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/repo/auth_repo.dart';
import 'package:personal_finance_assistant/src/features/auth/data/repositories/auth_repo_impl.dart';

part 'refresh_token_usecase.g.dart';

class RefreshTokenUsecase {
  final AuthRepo _authRepo;

  RefreshTokenUsecase(this._authRepo);

  Future<ApiResults<RefreshTokenResEntity>> call(RefreshTokenReqEntity req) async {
    final result = await _authRepo.refreshToken(req);

    return result.when(success: (data) => ApiResults.success(data), failure: (error) => ApiResults.failure(error));
  }
}

@riverpod
FutureOr<RefreshTokenUsecase> refreshTokenUsecase(Ref ref) async {
  return RefreshTokenUsecase(ref.watch(authRepoImplProvider.notifier));
}
