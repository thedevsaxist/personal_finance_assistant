import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/data_sources/session_manager.dart';
import '../../domain/entities/entities.dart';

part 'login_notifier.g.dart';
part 'login_notifier.freezed.dart';

@freezed
abstract class LoginState with _$LoginState {
  const factory LoginState({
    @Default("") String email,
    @Default("") String password,
    @Default(false) bool isLoading,
    @Default('') String? error,
    @Default(false) bool isPasswordVisible,
  }) = _LoginState;
}

@riverpod
class LoginScreenNotifier extends _$LoginScreenNotifier {
  SessionManager? _sessionManager;

  @override
  LoginState build() {
    _sessionManager = ref.watch(sessionManagerProvider.notifier);
    return LoginState();
  }

  void toggleVisibility() => state = state.copyWith(isPasswordVisible: !state.isPasswordVisible);

  Future<void> login() async {
    state = state.copyWith(isLoading: true, error: '');
    try {
      final req = LoginReqEntity(email: state.email, password: state.password);

      await _sessionManager?.login(req);
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void updateEmail(String email) => state = state.copyWith(email: email);

  void updatePassword(String password) => state = state.copyWith(password: password);

  void togglePasswordVisibility() =>
      state = state.copyWith(isPasswordVisible: !state.isPasswordVisible);
}
