// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reset_password_req_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ResetPasswordReqModel _$ResetPasswordReqModelFromJson(
  Map<String, dynamic> json,
) => _ResetPasswordReqModel(
  code: json['code'] as String,
  email: json['email'] as String,
  newPassword: json['newPassword'] as String,
);

Map<String, dynamic> _$ResetPasswordReqModelToJson(
  _ResetPasswordReqModel instance,
) => <String, dynamic>{
  'code': instance.code,
  'email': instance.email,
  'newPassword': instance.newPassword,
};
