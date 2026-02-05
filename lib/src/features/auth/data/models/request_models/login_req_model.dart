import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_req_model.g.dart';
part 'login_req_model.freezed.dart';

@freezed
abstract class LoginReqModel with _$LoginReqModel {
  const factory LoginReqModel({required String email, required String password}) = _LoginReqModel;

  factory LoginReqModel.fromJson(Map<String, dynamic> json) => _$LoginReqModelFromJson(json);
}
