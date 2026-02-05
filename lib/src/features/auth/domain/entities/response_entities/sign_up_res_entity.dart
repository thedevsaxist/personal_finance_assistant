import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starter_kit_supabase_version/src/features/auth/data/models/response_models/sign_up_res_model.dart';
import 'package:starter_kit_supabase_version/src/features/auth/domain/entities/user_entity.dart';

part 'sign_up_res_entity.freezed.dart';

@freezed
abstract class SignUpResEntity with _$SignUpResEntity {
  factory SignUpResEntity({
    required UserEntity user,
    // required String accessToken,
    // required String refreshToken,
    // required String expiryTime,
  }) = _SignUpResEntity;

  SignUpResEntity._();

  factory SignUpResEntity.fromModel(SignUpResModel model) {
    return SignUpResEntity(
      // accessToken: model.accessToken,
      // refreshToken: model.refreshToken,
      // expiryTime: model.expiryTime,
      user: UserEntity.fromModel(model.user),
    );
  }

  SignUpResModel toModel() {
    return SignUpResModel(
      // accessToken: accessToken,
      // refreshToken: refreshToken,
      // expiryTime: expiryTime,
      user: user.toModel(),
    );
  }
}
