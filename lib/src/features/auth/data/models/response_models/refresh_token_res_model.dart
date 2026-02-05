import 'package:freezed_annotation/freezed_annotation.dart';

part 'refresh_token_res_model.g.dart';
part 'refresh_token_res_model.freezed.dart';

@freezed
abstract class RefreshTokenResModel with _$RefreshTokenResModel {
  const factory RefreshTokenResModel({required String refreshToken, required String accessToken}) =
      _RefreshTokenResModel;

  factory RefreshTokenResModel.fromJson(Map<String, dynamic> json) =>
      _$RefreshTokenResModelFromJson(json);
}
