import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/storage/balance_storage.dart';
import '../../data/data_sources/session_manager.dart';
import '../../domain/entities/entities.dart';

part 'sign_up_notifier.g.dart';
part 'sign_up_notifier.freezed.dart';

@freezed
abstract class SignUpState with _$SignUpState {
  const factory SignUpState({
    @Default("") String email,
    @Default("") String password,
    @Default("") String firstName,
    @Default("") String lastName,
    @Default("") String phoneNumber,
    @Default(0) int age,
    @Default("") String occupation,
    @Default(0.0) double balance,
    @Default(false) bool isLoading,
    @Default('') String? error,
  }) = _SignUpState;
}

@riverpod
class SignUpScreenNotifier extends _$SignUpScreenNotifier {
  SessionManager? _sessionManager;

  @override
  SignUpState build() {
    _sessionManager = ref.watch(sessionManagerProvider.notifier);
    return SignUpState();
  }

  Future<void> signUp() async {
    state = state.copyWith(isLoading: true, error: '');
    try {
      final req = SignUpReqEntity(
        firstName: state.firstName,
        lastName: state.lastName,
        email: state.email,
        phoneNumber: state.phoneNumber,
        password: state.password,
        age: state.age,
        occupation: state.occupation,
        balance: state.balance,
      );
      await _sessionManager?.signUp(req);

      // Save initial balance to local storage
      await BalanceStorage.saveBalance(state.balance);

      if (ref.mounted) {
        state = state.copyWith(isLoading: false);
      }
    } catch (e) {
      if (ref.mounted) {
        state = state.copyWith(isLoading: false, error: e.toString());
      }
    }
  }

  void updateEmail(String email) => state = state.copyWith(email: email);
  void updateFirstName(String firstName) => state = state.copyWith(firstName: firstName);
  void updateLastName(String lastName) => state = state.copyWith(lastName: lastName);
  void updatePhoneNumber(String phoneNumber) => state = state.copyWith(phoneNumber: phoneNumber);
  void updatePassword(String password) => state = state.copyWith(password: password);
  void updateAge(int age) => state = state.copyWith(age: age);
  void updateOccupation(String occupation) => state = state.copyWith(occupation: occupation);
  void updateBalance(double balance) => state = state.copyWith(balance: balance);
}
