import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starter_kit_supabase_version/src/features/auth/data/models/user_model.dart';

part 'user_entity.freezed.dart';

@freezed
abstract class UserEntity with _$UserEntity {
  factory UserEntity({
    required String id,
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
  }) = _UserEntity;

  UserEntity._();

  factory UserEntity.fromModel(UserModel model) {
    return UserEntity(
      firstName: model.firstName,
      lastName: model.lastName,
      email: model.email,
      phoneNumber: model.phoneNumber,
      id: model.id,
    );
  }

  UserModel toModel() =>
      UserModel(id: id, email: email, lastName: lastName, firstName: firstName, phoneNumber: phoneNumber);
}
