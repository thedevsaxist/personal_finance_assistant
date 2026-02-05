import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starter_kit_supabase_version/src/features/auth/data/models/user_model.dart';

part 'sign_up_res_model.freezed.dart';
part 'sign_up_res_model.g.dart';

@freezed
abstract class SignUpResModel with _$SignUpResModel {
  const factory SignUpResModel({
    required UserModel user,
    // required String accessToken,
    // required String refreshToken,
    // required String expiryTime,
  }) = _SignUpResModel;

  factory SignUpResModel.fromJson(Map<String, dynamic> json) => _$SignUpResModelFromJson(json);
}
