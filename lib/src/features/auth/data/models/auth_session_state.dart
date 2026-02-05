// ignore_for_file: req_res_model_naming
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starter_kit_supabase_version/src/features/auth/domain/entities/auth_session_entity.dart';

part 'auth_session_state.freezed.dart';

@freezed
abstract class AuthSessionState with _$AuthSessionState {
  // const factory AuthSessionState.loading() = _Loading;
  const factory AuthSessionState.authenticated(AuthSessionEntity user) = _Authenticated;
  const factory AuthSessionState.unauthenticated() = _Unauthenticated;

  const AuthSessionState._();

  @override
  String toString() {
    return when(authenticated: (e) => 'Authenticated as ${e.user.email}', unauthenticated: () => 'Unauthenticated');
  }
}
