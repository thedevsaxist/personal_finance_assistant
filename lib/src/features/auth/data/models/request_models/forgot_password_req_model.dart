import 'package:freezed_annotation/freezed_annotation.dart';

part 'forgot_password_req_model.g.dart';
part 'forgot_password_req_model.freezed.dart';

@freezed
abstract class ForgotPasswordReqModel with _$ForgotPasswordReqModel {
  const factory ForgotPasswordReqModel({required String email}) =
      _ForgotPasswordReqModel;

  factory ForgotPasswordReqModel.fromJson(Map<String, dynamic> json) =>
      _$ForgotPasswordReqModelFromJson(json);
}
