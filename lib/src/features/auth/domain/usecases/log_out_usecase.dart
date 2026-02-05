import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starter_kit_supabase_version/src/features/auth/domain/repo/auth_repo.dart';
import 'package:starter_kit_supabase_version/src/features/auth/data/repositories/auth_repo_impl.dart';

part 'log_out_usecase.g.dart';

class LogOutUsecase {
  final AuthRepo _authRepo;

  LogOutUsecase(this._authRepo);

  Future<void> call() async {
    await _authRepo.logout();
  }
}

@riverpod
FutureOr<LogOutUsecase> logOutUsecase(Ref ref) async {
  return LogOutUsecase(ref.watch(authRepoImplProvider.notifier));
}
