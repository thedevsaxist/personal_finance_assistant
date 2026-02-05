import 'package:personal_finance_assistant/src/core/network/api_results.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/entities/auth_session_entity.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/entities/request_entities/forgot_password_req_entity.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/entities/request_entities/login_req_entity.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/entities/request_entities/refresh_token_req_entity.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/entities/request_entities/resend_otp_req_entity.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/entities/request_entities/reset_password_req_entity.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/entities/request_entities/verify_email_req_entity.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/entities/request_entities/sign_up_req_entity.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/entities/response_entities/login_res_entity.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/entities/response_entities/refresh_token_res_entity.dart';
import 'package:personal_finance_assistant/src/features/auth/domain/entities/response_entities/sign_up_res_entity.dart';

abstract class AuthRepo {
  Future<ApiResults<LoginResEntity>> login(LoginReqEntity req);

  Future<ApiResults<SignUpResEntity>> signup(SignUpReqEntity req);

  Future<ApiResults<void>> verifyEmail(VerifyEmailReqEntity req);

  Future<ApiResults<void>> resetPassword(ResetPasswordReqEntity req);

  Future<ApiResults<void>> forgotPassword(ForgotPasswordReqEntity req);

  Future<ApiResults<void>> resendOtp(ResendOtpReqEntity req);

  Future<ApiResults<RefreshTokenResEntity>> refreshToken(RefreshTokenReqEntity req);

  Future<AuthSessionEntity?> loadSession();

  Future<void> logout();
  Future<ApiResults<void>> deleteAccount();
}
