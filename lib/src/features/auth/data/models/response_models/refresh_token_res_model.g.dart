// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'refresh_token_res_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RefreshTokenResModel _$RefreshTokenResModelFromJson(
  Map<String, dynamic> json,
) => _RefreshTokenResModel(
  refreshToken: json['refreshToken'] as String,
  accessToken: json['accessToken'] as String,
);

Map<String, dynamic> _$RefreshTokenResModelToJson(
  _RefreshTokenResModel instance,
) => <String, dynamic>{
  'refreshToken': instance.refreshToken,
  'accessToken': instance.accessToken,
};
