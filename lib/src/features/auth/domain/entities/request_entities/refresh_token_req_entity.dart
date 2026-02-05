import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:personal_finance_assistant/src/features/auth/data/models/request_models/refresh_token_req_model.dart';

part 'refresh_token_req_entity.freezed.dart';

@freezed
abstract class RefreshTokenReqEntity with _$RefreshTokenReqEntity {
  factory RefreshTokenReqEntity({required String refreshToken}) = _RefreshTokenReqEntity;

  RefreshTokenReqEntity._();

  factory RefreshTokenReqEntity.fromModel(RefreshTokenReqModel model) {
    return RefreshTokenReqEntity(refreshToken: model.refreshToken);
  }

  RefreshTokenReqModel toModel() {
    return RefreshTokenReqModel(refreshToken: refreshToken);
  }
}
