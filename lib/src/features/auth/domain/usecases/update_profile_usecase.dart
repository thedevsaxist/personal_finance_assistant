import 'package:personal_finance_assistant/src/core/network/api_results.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/repo/profile_repo.dart';
import 'package:personal_finance_assistant/src/features/auth/data/repositories/profile_repo_impl.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/entities/user_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:personal_finance_assistant/src/core/logger/logger_service.dart';

part 'update_profile_usecase.g.dart';

class UpdateProfileUsecase {
  final ProfileRepo _profileRepo;
  final LoggerService _logger;

  UpdateProfileUsecase(this._profileRepo, this._logger);

  Future<ApiResults<void>> call(UserEntity user) async {
    _logger.i("UpdateUserUsecase called for user: ${user.id}");
    return await _profileRepo.updateProfile(user);
  }
}

@riverpod
UpdateProfileUsecase updateProfileUsecase(Ref ref) {
  return UpdateProfileUsecase(ref.watch(profileRepoImplProvider.notifier), ref.watch(loggerServiceProvider));
}
