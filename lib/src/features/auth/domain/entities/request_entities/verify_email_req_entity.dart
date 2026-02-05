import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starter_kit_supabase_version/src/features/auth/data/models/request_models/verify_email_req_model.dart';

part 'verify_email_req_entity.freezed.dart';

@freezed
abstract class VerifyEmailReqEntity with _$VerifyEmailReqEntity {
  factory VerifyEmailReqEntity({required String code, required String email}) = _VerifyEmailReqEntity;

  VerifyEmailReqEntity._();

  factory VerifyEmailReqEntity.fromModel(VerifyEmailReqModel model) =>
      VerifyEmailReqEntity(code: model.code, email: model.email);

  VerifyEmailReqModel toModel() => VerifyEmailReqModel(code: code, email: email);
}
