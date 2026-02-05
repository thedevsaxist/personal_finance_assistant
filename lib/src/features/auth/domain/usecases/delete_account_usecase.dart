import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:personal_finance_assistant/src/core/network/api_results.dart';
import '../repo/auth_repo.dart';
import '../../data/repositories/auth_repo_impl.dart';

part 'delete_account_usecase.g.dart';

@riverpod
Future<DeleteAccountUsecase> deleteAccountUsecase(Ref ref) async {
  final authRepo = await ref.watch(authRepoImplProvider.future);
  return DeleteAccountUsecase(authRepo);
}

class DeleteAccountUsecase {
  final AuthRepo _authRepo;

  DeleteAccountUsecase(this._authRepo);

  Future<ApiResults<void>> call() async {
    return _authRepo.deleteAccount();
  }
}
