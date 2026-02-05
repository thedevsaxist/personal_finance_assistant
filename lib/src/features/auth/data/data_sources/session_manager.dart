import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:personal_finance_assistant/src/core/core.dart';

import '../../domain/entities/entities.dart';
import '../../domain/usecases/usecases.dart';
import '../models/auth_session_state.dart';

part 'session_manager.g.dart';

@riverpod
@Riverpod(keepAlive: true)
class SessionManager extends _$SessionManager {
  LoginUsecase? _login;
  SignupUsecase? _signup;
  LogOutUsecase? _logOut;
  // ResendOtpUsecase? _resendOtp;
  // VerifyEmailUsecase? _sendOtp;
  // RefreshTokenUsecase? _refreshToken;
  // ResetPasswordUsecase? _resetPassword;
  // ForgotPasswordUsecase? _forgotPassword;
  LoggerService? _loggerService;
   LoadSessionUsecase? _loadSession;
  DeleteAccountUsecase? _deleteAccount;

  @override
  FutureOr<AuthSessionState> build() async {
    // usecases
    _loggerService = ref.watch(loggerServiceProvider);
    _login = await ref.watch(loginUsecaseProvider.future);
    _logOut = await ref.watch(logOutUsecaseProvider.future);
    _signup = await ref.watch(signupUsecaseProvider.future);
    // _sendOtp = await ref.watch(verifyEmailUsecaseProvider.future);
    // _resendOtp = await ref.watch(resendOtpUsecaseProvider.future);
    _loadSession = await ref.watch(loadSessionUsecaseProvider.future);
    // _refreshToken = await ref.watch(refreshTokenUsecaseProvider.future);
    // _resetPassword = await ref.watch(resetPasswordUsecaseProvider.future);
    // _forgotPassword = await ref.watch(forgotPasswordUsecaseProvider.future);
    _deleteAccount = await ref.watch(deleteAccountUsecaseProvider.future);

    try {
      final session = await _loadSession?.call();

      final result = (session != null && session.expiryTime.isAfter(DateTime.now()))
          ? AuthSessionState.authenticated(session)
          : const AuthSessionState.unauthenticated();

      _loggerService?.i('Auth state: ${result.toString()}');

      return result;
    } catch (e, st) {
      _loggerService?.e('Failed to load session: $e $st');
      return const AuthSessionState.unauthenticated();
    }
  }

  Future<void> login(LoginReqEntity req) async {
    // state = const AsyncData(AuthSessionState.loading());

    try {
      final result = await _login?.call(req);
      if (!ref.mounted) return;

      result?.when(
        success: (data) => state = AsyncData(
          AuthSessionState.authenticated(
            AuthSessionEntity(
              user: data.user,
              accessToken: data.accessToken,
              refreshToken: data.refreshToken,
              expiryTime: data.expiryTime,
            ),
          ),
        ),
        failure: (error) => state = const AsyncData(AuthSessionState.unauthenticated()),
      );
    } catch (e, st) {
      if (!ref.mounted) return;
      _loggerService?.e("Login request couldn't be processed $e $st");
    }
  }

  Future<void> signUp(SignUpReqEntity req) async {
    final result = await _signup?.call(req);
    if (!ref.mounted) return;

    result?.when(
      success: (data) async {
        _loggerService?.i("SignUp successful, checking session data...");

        if (data.accessToken.isNotEmpty) {
          _loggerService?.i("Session found in signup response, transitioning to authenticated state.");
          state = AsyncData(
            AuthSessionState.authenticated(
              AuthSessionEntity(
                user: data.user,
                accessToken: data.accessToken,
                refreshToken: data.refreshToken,
                expiryTime: data.expiryTime,
              ),
            ),
          );
          return;
        }

        final session = await _loadSession?.call();
        if (session != null) {
          _loggerService?.i("Session loaded successfully, transitioning to authenticated state.");
          state = AsyncData(AuthSessionState.authenticated(session));
        } else {
          _loggerService?.w("SignUp successful but no session found. Attempting manual login fallback...");
          // Fallback: Attempt manual login if no session was returned (e.g. if auto-confirm is on but session was missed)
          await login(LoginReqEntity(email: req.email, password: req.password));
        }
      },
      failure: (error) {
        _loggerService?.e("SignUp failed: ${error.message}");
        state = const AsyncData(AuthSessionState.unauthenticated());
      },
    );
  }

  Future<void> logout() async {
    await _logOut?.call();
    if (!ref.mounted) return;
    state = const AsyncData(AuthSessionState.unauthenticated());
  }

  Future<void> deleteAccount() async {
    final result = await _deleteAccount?.call();
    if (!ref.mounted) return;

    result?.when(
      success: (_) {
        state = const AsyncData(AuthSessionState.unauthenticated());
      },
      failure: (error) {
        _loggerService?.e("Account deletion failed: ${error.message}");
      },
    );
  }
}
