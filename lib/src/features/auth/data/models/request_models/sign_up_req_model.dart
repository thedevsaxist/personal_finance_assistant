import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_up_req_model.g.dart';
part 'sign_up_req_model.freezed.dart';

@freezed
abstract class SignUpReqModel with _$SignUpReqModel {
  const factory SignUpReqModel({
    required String password,
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
    required int age,
    required String occupation,
    required double balance,
  }) = _SignUpReqModel;

  factory SignUpReqModel.fromJson(Map<String, dynamic> json) => _$SignUpReqModelFromJson(json);
}
