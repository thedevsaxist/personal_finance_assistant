import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:personal_finance_assistant/src/features/auth/data/models/request_models/sign_up_req_model.dart';

part 'sign_up_req_entity.freezed.dart';

@freezed
abstract class SignUpReqEntity with _$SignUpReqEntity {
  factory SignUpReqEntity({
    required String password,
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
    required int age,
    required String occupation,
    required double balance,
  }) = _SignUpReqEntity;

  SignUpReqEntity._();

  factory SignUpReqEntity.fromModel(SignUpReqModel model) {
    return SignUpReqEntity(
      email: model.email,
      password: model.password,
      firstName: model.firstName,
      lastName: model.lastName,
      phoneNumber: model.phoneNumber,
      age: model.age,
      occupation: model.occupation,
      balance: model.balance,
    );
  }

  SignUpReqModel toModel() {
    return SignUpReqModel(
      email: email,
      password: password,
      firstName: firstName,
      lastName: lastName,
      phoneNumber: phoneNumber,
      age: age,
      occupation: occupation,
      balance: balance,
    );
  }
}
