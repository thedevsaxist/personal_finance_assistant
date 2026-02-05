import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starter_kit_supabase_version/src/features/auth/data/models/response_models/login_res_model.dart';
import 'package:starter_kit_supabase_version/src/features/auth/domain/entities/user_entity.dart';

part 'login_res_entity.freezed.dart';

@freezed
abstract class LoginResEntity with _$LoginResEntity {
  factory LoginResEntity({
    required UserEntity user,
    required String accessToken,
    required String refreshToken,
    required DateTime expiryTime,
  }) = _LoginResEntity;

  LoginResEntity._();

  factory LoginResEntity.fromModel(LoginResModel model) {
    return LoginResEntity(
      accessToken: model.accessToken,
      refreshToken: model.refreshToken,
      expiryTime: model.expiryTime,
      user: UserEntity.fromModel(model.user),
    );
  }

  LoginResModel toModel() {
    return LoginResModel(
      accessToken: accessToken,
      refreshToken: refreshToken,
      expiryTime: expiryTime,
      user: user.toModel(),
    );
  }
}
