import 'package:personal_finance_assistant/src/core/utils/constants.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:personal_finance_assistant/src/core/network/api_results.dart';
import 'package:personal_finance_assistant/src/core/logger/logger_service.dart';
import 'package:personal_finance_assistant/src/core/storage/local_storage.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/entities/request_entities/sign_up_req_entity.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/repo/auth_repo.dart';
import 'package:personal_finance_assistant/src/features/auth/data/repositories/auth_repo_impl.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/entities/response_entities/sign_up_res_entity.dart';

import '../repo/profile_repo.dart';
import '../../data/repositories/profile_repo_impl.dart';

part 'signup_usecase.g.dart';

class SignupUsecase {
  final AuthRepo _authRepo;
  final ProfileRepo _profileRepo;
  final LocalStorage _localStorage;
  final LoggerService _logger;

  SignupUsecase(this._authRepo, this._profileRepo, this._logger, this._localStorage);

  Future<ApiResults<SignUpResEntity>> call(SignUpReqEntity req) async {
    final result = await _authRepo.signup(req);

    return result.when(
      success: (data) async {
        _localStorage.setString(Constants.userData, data.user.toString());
        _logger.i("User data saved successfully ✅");

        // Create profile in profiles table
        await _profileRepo.createProfile(data.user);

        return ApiResults.success(data);
      },
      failure: (error) => ApiResults.failure(error),
    );
  }
}

@riverpod
FutureOr<SignupUsecase> signupUsecase(Ref ref) async {
  final localStorage = await ref.watch(localStorageProvider.future);

  return SignupUsecase(
    ref.watch(authRepoImplProvider.notifier),
    ref.watch(profileRepoImplProvider.notifier),
    ref.watch(loggerServiceProvider),
    localStorage,
  );
}
