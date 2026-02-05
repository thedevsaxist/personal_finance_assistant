import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starter_kit_supabase_version/src/features/auth/data/models/auth_session_model.dart';
import 'package:starter_kit_supabase_version/src/features/auth/domain/entities/user_entity.dart';

part 'auth_session_entity.freezed.dart';

@freezed
abstract class AuthSessionEntity with _$AuthSessionEntity {
  factory AuthSessionEntity({
    required UserEntity user,
    required String accessToken,
    required String refreshToken,
    required DateTime expiryTime,
  }) = _AuthSessionEntity;

  AuthSessionEntity._();

  factory AuthSessionEntity.fromModel(AuthSessionModel model) {
    return AuthSessionEntity(
      user: UserEntity.fromModel(model.user),
      accessToken: model.accessToken,
      refreshToken: model.refreshToken,
      expiryTime: model.expiryTime,
    );
  }

  AuthSessionModel toModel() {
    return AuthSessionModel(
      user: user.toModel(),
      accessToken: accessToken,
      refreshToken: refreshToken,
      expiryTime: expiryTime,
    );
  }
}
