import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starter_kit_supabase_version/src/features/auth/data/models/request_models/forgot_password_req_model.dart';

part 'forgot_password_req_entity.freezed.dart';

@freezed
abstract class ForgotPasswordReqEntity with _$ForgotPasswordReqEntity {
  factory ForgotPasswordReqEntity({required String email}) = _ForgotPasswordReqEntity;

  ForgotPasswordReqEntity._();

  factory ForgotPasswordReqEntity.fromModel(ForgotPasswordReqModel model) {
    return ForgotPasswordReqEntity(email: model.email);
  }

  ForgotPasswordReqModel toModel() {
    return ForgotPasswordReqModel(email: email);
  }
}
