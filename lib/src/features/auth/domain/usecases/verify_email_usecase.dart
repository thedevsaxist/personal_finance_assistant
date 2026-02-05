import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starter_kit_supabase_version/src/core/network/api_results.dart';
import 'package:starter_kit_supabase_version/src/features/auth/domain/repo/auth_repo.dart';
import 'package:starter_kit_supabase_version/src/features/auth/data/repositories/auth_repo_impl.dart';
import 'package:starter_kit_supabase_version/src/features/auth/domain/entities/request_entities/verify_email_req_entity.dart';

part 'verify_email_usecase.g.dart';

class VerifyEmailUsecase {
  final AuthRepo _authRepo;

  VerifyEmailUsecase(this._authRepo);

  Future<ApiResults<void>> call(VerifyEmailReqEntity req) async {
    final result = await _authRepo.verifyEmail(req);

    return result.when(
      success: (data) async => ApiResults.success(data),
      failure: (error) => ApiResults.failure(error),
    );
  }
}

@riverpod
FutureOr<VerifyEmailUsecase> verifyEmailUsecase(Ref ref) async {
  return VerifyEmailUsecase(ref.watch(authRepoImplProvider.notifier));
}
