import 'package:freezed_annotation/freezed_annotation.dart';

part 'verify_email_req_model.g.dart';
part 'verify_email_req_model.freezed.dart';

@freezed
abstract class VerifyEmailReqModel with _$VerifyEmailReqModel {
  const factory VerifyEmailReqModel({required String code, required String email}) =
      _VerifyEmailReqModel;

  factory VerifyEmailReqModel.fromJson(Map<String, dynamic> json) =>
      _$VerifyEmailReqModelFromJson(json);
}
