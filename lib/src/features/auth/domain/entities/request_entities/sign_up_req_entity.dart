import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starter_kit_supabase_version/src/features/auth/data/models/request_models/sign_up_req_model.dart';

part 'sign_up_req_entity.freezed.dart';

@freezed
abstract class SignUpReqEntity with _$SignUpReqEntity {
  factory SignUpReqEntity({
    required String password,
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
  }) = _SignUpReqEntity;

  SignUpReqEntity._();

  factory SignUpReqEntity.fromModel(SignUpReqModel model) {
    return SignUpReqEntity(
      email: model.email,
      password: model.password,
      firstName: model.firstName,
      lastName: model.lastName,
      phoneNumber: model.phoneNumber,
    );
  }

  SignUpReqModel toModel() {
    return SignUpReqModel(
      email: email,
      password: password,
      firstName: firstName,
      lastName: lastName,
      phoneNumber: phoneNumber,
    );
  }
}
