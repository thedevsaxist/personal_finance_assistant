import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starter_kit_supabase_version/src/core/network/api_results.dart';
import 'package:starter_kit_supabase_version/src/features/auth/domain/entities/request_entities/forgot_password_req_entity.dart';
import 'package:starter_kit_supabase_version/src/features/auth/domain/repo/auth_repo.dart';
import 'package:starter_kit_supabase_version/src/features/auth/data/repositories/auth_repo_impl.dart';

part 'forgot_password_usecase.g.dart';

class ForgotPasswordUsecase {
  final AuthRepo _authRepo;

  ForgotPasswordUsecase(this._authRepo);

  Future<ApiResults<void>> call(ForgotPasswordReqEntity req) async {
    final result = await _authRepo.forgotPassword(req);

    return result.when(
      success: (data) async => ApiResults.success(data),
      failure: (error) => ApiResults.failure(error),
    );
  }
}

@riverpod
FutureOr<ForgotPasswordUsecase> forgotPasswordUsecase(Ref ref) async {
  return ForgotPasswordUsecase(ref.watch(authRepoImplProvider.notifier));
}
