// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_up_res_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SignUpResModel _$SignUpResModelFromJson(Map<String, dynamic> json) =>
    _SignUpResModel(
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
      expiryTime: DateTime.parse(json['expiryTime'] as String),
    );

Map<String, dynamic> _$SignUpResModelToJson(_SignUpResModel instance) =>
    <String, dynamic>{
      'user': instance.user,
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
      'expiryTime': instance.expiryTime.toIso8601String(),
    };
