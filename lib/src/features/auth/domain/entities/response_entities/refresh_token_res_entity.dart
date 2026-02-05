import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starter_kit_supabase_version/src/features/auth/data/models/response_models/refresh_token_res_model.dart';

part 'refresh_token_res_entity.freezed.dart';

@freezed
abstract class RefreshTokenResEntity with _$RefreshTokenResEntity {
  factory RefreshTokenResEntity({required String refreshToken, required String accessToken}) = _RefreshTokenResEntity;

  RefreshTokenResEntity._();

  factory RefreshTokenResEntity.fromModel(RefreshTokenResModel model) {
    return RefreshTokenResEntity(refreshToken: model.refreshToken, accessToken: model.accessToken);
  }

  RefreshTokenResModel toModel() {
    return RefreshTokenResModel(refreshToken: refreshToken, accessToken: accessToken);
  }
}
