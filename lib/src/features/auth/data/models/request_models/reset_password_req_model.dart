import 'package:freezed_annotation/freezed_annotation.dart';

part 'reset_password_req_model.g.dart';
part 'reset_password_req_model.freezed.dart';

@freezed
abstract class ResetPasswordReqModel with _$ResetPasswordReqModel {
  const factory ResetPasswordReqModel({
    required String code,
    required String email,
    required String newPassword,
  }) = _ResetPasswordReqModel;

  factory ResetPasswordReqModel.fromJson(Map<String, dynamic> json) =>
      _$ResetPasswordReqModelFromJson(json);
}
