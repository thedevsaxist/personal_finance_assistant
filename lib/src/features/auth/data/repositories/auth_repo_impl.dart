import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:personal_finance_assistant/src/core/core.dart';
import 'package:personal_finance_assistant/src/core/network/supabase_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/entities/entities.dart';
import '../../domain/repo/auth_repo.dart';
// Note: Removed AuthClient and SessionLocalDataSource imports

part 'auth_repo_impl.g.dart';

@riverpod
class AuthRepoImpl extends _$AuthRepoImpl with RequestHandler implements AuthRepo {
  late final SupabaseClient _supabaseClient;

  @override
  FutureOr<AuthRepoImpl> build() {
    _supabaseClient = ref.watch(supabaseClientProvider);
    return this;
  }

  LoginResEntity _mapSessionToLoginRes(Session session, User user) {
    return LoginResEntity(
      accessToken: session.accessToken,
      refreshToken: session.refreshToken ?? '',
      expiryTime: DateTime.now().add(Duration(seconds: session.expiresIn ?? 3600)),
      user: UserEntity(
        id: user.id,
        email: user.email ?? '',
        firstName: user.userMetadata?['first_name'] ?? '',
        lastName: user.userMetadata?['last_name'] ?? '',
        phoneNumber: user.phone ?? user.userMetadata?['phone_number'] ?? '',
      ),
    );
  }

  AuthSessionEntity _mapSessionToAuthSession(Session session, User user) {
    return AuthSessionEntity(
      accessToken: session.accessToken,
      refreshToken: session.refreshToken ?? '',
      expiryTime: DateTime.now().add(Duration(seconds: session.expiresIn ?? 3600)),
      user: UserEntity(
        id: user.id,
        email: user.email ?? '',
        firstName: user.userMetadata?['first_name'] ?? '',
        lastName: user.userMetadata?['last_name'] ?? '',
        phoneNumber: user.phone ?? user.userMetadata?['phone_number'] ?? '',
      ),
    );
  }

  @override
  Future<ApiResults<LoginResEntity>> login(LoginReqEntity req) async {
    return handleRequest(() async {
      final response = await _supabaseClient.auth.signInWithPassword(email: req.email, password: req.password);

      final session = response.session;
      final user = response.user;

      if (session == null || user == null) {
        throw const AuthException("Login failed");
      }

      return ApiResults.success(_mapSessionToLoginRes(session, user));
    });
  }

  @override
  Future<ApiResults<void>> verifyEmail(VerifyEmailReqEntity req) async {
    return handleRequest(() async {
      await _supabaseClient.auth.verifyOTP(type: OtpType.signup, token: req.code, email: req.email);
      return const ApiResults.success(null);
    });
  }

  @override
  Future<ApiResults<SignUpResEntity>> signup(SignUpReqEntity req) async {
    return handleRequest(() async {
      final response = await _supabaseClient.auth.signUp(
        email: req.email,
        password: req.password,
        phone: req.phoneNumber,
        data: {'first_name': req.firstName, 'last_name': req.lastName, 'phone_number': req.phoneNumber},
      );

      final user = response.user;

      if (user == null) {
        throw const AuthException("Signup failed");
      }

      return ApiResults.success(
        SignUpResEntity(
          user: UserEntity(
            id: user.id,
            email: user.email ?? req.email,
            firstName: req.firstName,
            lastName: req.lastName,
            phoneNumber: req.phoneNumber,
          ),
        ),
      );
    });
  }

  @override
  Future<ApiResults<void>> forgotPassword(ForgotPasswordReqEntity req) async {
    return handleRequest(() async {
      await _supabaseClient.auth.resetPasswordForEmail(req.email);
      return const ApiResults.success(null);
    });
  }

  @override
  Future<ApiResults<RefreshTokenResEntity>> refreshToken(RefreshTokenReqEntity req) async {
    // Refresh token is often background, maybe we don't want global loading?
    // If we do:
    // Refresh token is often background, maybe we don't want global loading?
    // If we do:
    return handleRequest(() async {
      final response = await _supabaseClient.auth.setSession(req.refreshToken);

      final session = response.session;
      final user = response.user;

      if (session == null || user == null) {
        throw const AuthException("Refresh failed");
      }

      return ApiResults.success(
        RefreshTokenResEntity(accessToken: session.accessToken, refreshToken: session.refreshToken ?? ''),
      );
    });
  }

  @override
  Future<ApiResults<void>> resendOtp(ResendOtpReqEntity req) async {
    return handleRequest(() async {
      await _supabaseClient.auth.resend(type: OtpType.signup, email: req.email);
      return const ApiResults.success(null);
    });
  }

  @override
  Future<ApiResults<void>> resetPassword(ResetPasswordReqEntity req) async {
    return handleRequest(() async {
      await _supabaseClient.auth.updateUser(UserAttributes(password: req.newPassword));
      return const ApiResults.success(null);
    });
  }

  @override
  Future<AuthSessionEntity?> loadSession() async {
    // Load session is fast and local often, might not need loading indicator.
    // Usually happens on splash screen.
    final session = _supabaseClient.auth.currentSession;
    final user = _supabaseClient.auth.currentUser;

    if (session == null || user == null) {
      return null;
    }

    return _mapSessionToAuthSession(session, user);
  }

  @override
  Future<void> logout() async {
    handleRequest(() async {
      await _supabaseClient.auth.signOut();
      ref.read(loggerServiceProvider).w("User logged out");
      return const ApiResults.success(null);
    });
  }
}
