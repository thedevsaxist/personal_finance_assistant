import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starter_kit_supabase_version/src/core/network/api_results.dart';
import 'package:starter_kit_supabase_version/src/features/auth/domain/entities/request_entities/resend_otp_req_entity.dart';
import 'package:starter_kit_supabase_version/src/features/auth/domain/repo/auth_repo.dart';
import 'package:starter_kit_supabase_version/src/features/auth/data/repositories/auth_repo_impl.dart';

part 'resend_otp_usecase.g.dart';

class ResendOtpUsecase {
  final AuthRepo _authRepo;

  ResendOtpUsecase(this._authRepo);

  Future<ApiResults<void>> call(ResendOtpReqEntity req) async {
    final result = await _authRepo.resendOtp(req);

    return result.when(
      success: (data) async => ApiResults.success(data),
      failure: (error) => ApiResults.failure(error),
    );
  }
}

@riverpod
FutureOr<ResendOtpUsecase> resendOtpUsecase(Ref ref) async {
  return ResendOtpUsecase(ref.watch(authRepoImplProvider.notifier));
}
