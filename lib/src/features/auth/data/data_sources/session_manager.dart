import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starter_kit_supabase_version/src/core/core.dart';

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
  ResendOtpUsecase? _resendOtp;
  VerifyEmailUsecase? _sendOtp;
  RefreshTokenUsecase? _refreshToken;
  ResetPasswordUsecase? _resetPassword;
  ForgotPasswordUsecase? _forgotPassword;
  late final LoggerService _loggerService;
  late final LoadSessionUsecase _loadSession;

  @override
  FutureOr<AuthSessionState> build() async {
    // usecases
    _loggerService = ref.watch(loggerServiceProvider);
    _login = await ref.watch(loginUsecaseProvider.future);
    _logOut = await ref.watch(logOutUsecaseProvider.future);
    _signup = await ref.watch(signupUsecaseProvider.future);
    _sendOtp = await ref.watch(verifyEmailUsecaseProvider.future);
    _resendOtp = await ref.watch(resendOtpUsecaseProvider.future);
    _loadSession = await ref.watch(loadSessionUsecaseProvider.future);
    _refreshToken = await ref.watch(refreshTokenUsecaseProvider.future);
    _resetPassword = await ref.watch(resetPasswordUsecaseProvider.future);
    _forgotPassword = await ref.watch(forgotPasswordUsecaseProvider.future);

    try {
      final session = await _loadSession();

      final result = (session != null && session.expiryTime.isAfter(DateTime.now()))
          ? AuthSessionState.authenticated(session)
          : const AuthSessionState.unauthenticated();

      _loggerService.i('Auth state: ${result.toString()}');

      return result;
    } catch (e, st) {
      _loggerService.e('Failed to load session: $e $st');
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
      _loggerService.e("Login request couldn't be processed $e $st");
    }
  }

  Future<void> signUp(SignUpReqEntity req) async {
    // state = const AsyncData(AuthSessionState.loading());

    await _signup?.call(req);
    if (!ref.mounted) return;

    // result?.when(
    //   success: (data) => state = AsyncData(AuthSessionState.authenticated(data.user)),
    //   failure: (error) => state = const AsyncData(AuthSessionState.unauthenticated()),
    // );
  }

  Future<void> logout() async {
    await _logOut?.call();
    if (!ref.mounted) return;
    state = const AsyncData(AuthSessionState.unauthenticated());
  }
}
