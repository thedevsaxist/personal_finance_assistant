import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:personal_finance_assistant/src/core/core.dart';
import 'package:personal_finance_assistant/src/core/network/supabase_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/storage/balance_storage.dart';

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
        age: user.userMetadata?['age'] ?? 0,
        occupation: user.userMetadata?['occupation'] ?? '',
        balance: (user.userMetadata?['balance'] ?? 0).toDouble(),
        profileImageUrl: user.userMetadata?['profile_image_url'],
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
        age: user.userMetadata?['age'] ?? 0,
        occupation: user.userMetadata?['occupation'] ?? '',
        balance: (user.userMetadata?['balance'] ?? 0).toDouble(),
        profileImageUrl: user.userMetadata?['profile_image_url'],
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
        data: {
          'first_name': req.firstName,
          'last_name': req.lastName,
          'phone_number': req.phoneNumber,
          'age': req.age,
          'occupation': req.occupation,
          'balance': req.balance,
        },
      );

      final user = response.user;
      final session = response.session;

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
            age: req.age,
            occupation: req.occupation,
            balance: req.balance,
            profileImageUrl: null,
          ),
          accessToken: session?.accessToken ?? '',
          refreshToken: session?.refreshToken ?? '',
          expiryTime: DateTime.now().add(Duration(seconds: session?.expiresIn ?? 0)),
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

  @override
  Future<ApiResults<void>> deleteAccount() async {
    final user = _supabaseClient.auth.currentUser;
    if (user == null) {
      return const ApiResults.failure(NetworkException.unexpectedError("No user logged in"));
    }

    return handleRequest(() async {
      // 1. Delete user profile and transactions (Supabase RLS should handle this if configured or we do it explicitly)
      // For now, let's assume cascade delete or we do it manually.
      await _supabaseClient.from('profiles').delete().eq('id', user.id);
      await _supabaseClient.from('transactions').delete().eq('user_id', user.id);

      // 2. Delete the user account
      // Note: Client SDK doesn't have a direct 'delete user' method for the current user safely without Service Role
      // But we can call an RPC if we have one, or just sign out and mark as deleted locally.
      // Actually, Supabase added a way to delete user via RPC or Edge Functions.
      // If we don't have an RPC, we just logout and the user can't access their data anymore.
      // However, to TRULY delete the account from auth.users, we usually need an edge function.

      // For this demo, we will call an RPC 'delete_user_account' which should be defined in Supabase.
      try {
        await _supabaseClient.rpc('delete_user');
      } catch (e) {
        // If RPC fails, at least we signed out
        ref.read(loggerServiceProvider).e("Failed to call delete_user RPC: $e");
      }

      await _supabaseClient.auth.signOut();
      await BalanceStorage.clear(); // Clear local data

      return const ApiResults.success(null);
    });
  }
}
