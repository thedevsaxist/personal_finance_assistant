import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starter_kit_supabase_version/src/core/network/api_results.dart';
import 'package:starter_kit_supabase_version/src/features/auth/domain/entities/request_entities/reset_password_req_entity.dart';
import 'package:starter_kit_supabase_version/src/features/auth/domain/repo/auth_repo.dart';
import 'package:starter_kit_supabase_version/src/features/auth/data/repositories/auth_repo_impl.dart';

part 'reset_password_usecase.g.dart';

class ResetPasswordUsecase {
  final AuthRepo _authRepo;

  ResetPasswordUsecase(this._authRepo);

  Future<ApiResults<void>> call(ResetPasswordReqEntity req) async {
    final result = await _authRepo.resetPassword(req);

    return result.when(
      success: (data) async => ApiResults.success(data),
      failure: (error) => ApiResults.failure(error),
    );
  }
}

@riverpod
FutureOr<ResetPasswordUsecase> resetPasswordUsecase(Ref ref) async {
  return ResetPasswordUsecase(ref.watch(authRepoImplProvider.notifier));
}
