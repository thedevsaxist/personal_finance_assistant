import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/entities/auth_session_entity.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/repo/auth_repo.dart';
import 'package:personal_finance_assistant/src/features/auth/data/repositories/auth_repo_impl.dart';

part 'load_session_usecase.g.dart';

class LoadSessionUsecase {
  final AuthRepo _authRepo;

  LoadSessionUsecase(this._authRepo);

  Future<AuthSessionEntity?> call() async {
    return await _authRepo.loadSession();
  }
}

@riverpod
FutureOr<LoadSessionUsecase> loadSessionUsecase(Ref ref) async {
  return LoadSessionUsecase(ref.watch(authRepoImplProvider.notifier));
}
