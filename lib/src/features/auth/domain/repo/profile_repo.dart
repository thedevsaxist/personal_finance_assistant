import 'package:personal_finance_assistant/src/core/network/api_results.dart';
import '../entities/user_entity.dart';

abstract class ProfileRepo {
  Future<ApiResults<void>> createProfile(UserEntity user);
  Future<ApiResults<UserEntity>> getProfile(String userId);
  Future<ApiResults<void>> updateProfile(UserEntity user);
}
