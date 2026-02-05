import 'package:freezed_annotation/freezed_annotation.dart';

part 'refresh_token_req_model.g.dart';
part 'refresh_token_req_model.freezed.dart';

@freezed
abstract class RefreshTokenReqModel with _$RefreshTokenReqModel {
  const factory RefreshTokenReqModel({required String refreshToken}) = _RefreshTokenReqModel;

  factory RefreshTokenReqModel.fromJson(Map<String, dynamic> json) =>
      _$RefreshTokenReqModelFromJson(json);
}
