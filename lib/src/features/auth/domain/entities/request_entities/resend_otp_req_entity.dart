import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starter_kit_supabase_version/src/features/auth/data/models/request_models/resend_otp_req_model.dart';

part 'resend_otp_req_entity.freezed.dart';

@freezed
abstract class ResendOtpReqEntity with _$ResendOtpReqEntity {
  factory ResendOtpReqEntity({required String email}) = _ResendOtpReqEntity;

  ResendOtpReqEntity._();

  factory ResendOtpReqEntity.fromModel(ResendOtpReqModel model) {
    return ResendOtpReqEntity(email: model.email);
  }

  ResendOtpReqModel toModel() {
    return ResendOtpReqModel(email: email);
  }
}
