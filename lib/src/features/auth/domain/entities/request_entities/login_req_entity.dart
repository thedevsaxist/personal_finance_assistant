import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starter_kit_supabase_version/src/features/auth/data/models/request_models/login_req_model.dart';

part 'login_req_entity.freezed.dart';

@freezed
abstract class LoginReqEntity with _$LoginReqEntity {
  factory LoginReqEntity({required String email, required String password}) = _LoginReqEntity;

  LoginReqEntity._();

  factory LoginReqEntity.fromModel(LoginReqModel model) {
    return LoginReqEntity(email: model.email, password: model.password);
  }

  LoginReqModel toModel() {
    return LoginReqModel(email: email, password: password);
  }
}
