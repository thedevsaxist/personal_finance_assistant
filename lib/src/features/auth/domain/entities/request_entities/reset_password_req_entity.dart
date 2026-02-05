import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starter_kit_supabase_version/src/features/auth/data/models/request_models/reset_password_req_model.dart';

part 'reset_password_req_entity.freezed.dart';

@freezed
abstract class ResetPasswordReqEntity with _$ResetPasswordReqEntity {
  factory ResetPasswordReqEntity({required String code, required String email, required String newPassword}) =
      _ResetPasswordReqEntity;

  ResetPasswordReqEntity._();

  factory ResetPasswordReqEntity.fromModel(ResetPasswordReqModel model) {
    return ResetPasswordReqEntity(email: model.email, newPassword: model.newPassword, code: model.code);
  }

  ResetPasswordReqModel toModel() {
    return ResetPasswordReqModel(email: email, newPassword: newPassword, code: code);
  }
}
