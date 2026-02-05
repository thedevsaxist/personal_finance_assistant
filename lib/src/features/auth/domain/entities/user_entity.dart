import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:personal_finance_assistant/src/features/auth/data/models/user_model.dart';

part 'user_entity.freezed.dart';

@freezed
abstract class UserEntity with _$UserEntity {
  factory UserEntity({
    required String id,
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
    required int age,
    required String occupation,
    required double balance,
    String? profileImageUrl,
  }) = _UserEntity;

  UserEntity._();

  factory UserEntity.fromModel(UserModel model) {
    return UserEntity(
      firstName: model.firstName,
      lastName: model.lastName,
      email: model.email,
      phoneNumber: model.phoneNumber,
      id: model.id,
      age: model.age,
      occupation: model.occupation,
      balance: model.balance,
      profileImageUrl: model.profileImageUrl,
    );
  }

  UserModel toModel() => UserModel(
    id: id,
    email: email,
    lastName: lastName,
    firstName: firstName,
    phoneNumber: phoneNumber,
    age: age,
    occupation: occupation,
    balance: balance,
    profileImageUrl: profileImageUrl,
  );
}
