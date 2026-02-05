import 'package:freezed_annotation/freezed_annotation.dart';

part 'resend_otp_req_model.g.dart';
part 'resend_otp_req_model.freezed.dart';

@freezed
abstract class ResendOtpReqModel with _$ResendOtpReqModel {
  const factory ResendOtpReqModel({required String email}) =
      _ResendOtpReqModel;

  factory ResendOtpReqModel.fromJson(Map<String, dynamic> json) =>
      _$ResendOtpReqModelFromJson(json);
}
