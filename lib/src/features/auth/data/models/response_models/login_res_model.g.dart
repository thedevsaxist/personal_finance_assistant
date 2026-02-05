// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_res_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginResModel _$LoginResModelFromJson(Map<String, dynamic> json) =>
    _LoginResModel(
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
      expiryTime: DateTime.parse(json['expiryTime'] as String),
    );

Map<String, dynamic> _$LoginResModelToJson(_LoginResModel instance) =>
    <String, dynamic>{
      'user': instance.user.toJson(),
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
      'expiryTime': instance.expiryTime.toIso8601String(),
    };
