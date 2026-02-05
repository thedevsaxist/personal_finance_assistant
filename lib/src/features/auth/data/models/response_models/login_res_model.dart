import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starter_kit_supabase_version/src/features/auth/data/models/user_model.dart';

part 'login_res_model.g.dart';
part 'login_res_model.freezed.dart';

@freezed
abstract class LoginResModel with _$LoginResModel {
  // ignore: invalid_annotation_target
  @JsonSerializable(explicitToJson: true)
  const factory LoginResModel({
    required UserModel user,
    required String accessToken,
    required String refreshToken,
    required DateTime expiryTime,
  }) = _LoginResModel;

  factory LoginResModel.fromJson(Map<String, dynamic> json) => _$LoginResModelFromJson(json);
}
