import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:personal_finance_assistant/src/core/core.dart';
import 'package:personal_finance_assistant/src/core/network/supabase_provider.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repo/profile_repo.dart';

part 'profile_repo_impl.g.dart';

@riverpod
class ProfileRepoImpl extends _$ProfileRepoImpl with RequestHandler implements ProfileRepo {
  late final SupabaseClient _supabaseClient;

  @override
  ProfileRepoImpl build() {
    _supabaseClient = ref.watch(supabaseClientProvider);
    return this;
  }

  @override
  Future<ApiResults<void>> createProfile(UserEntity user) async {
    return handleRequest(() async {
      await _supabaseClient.from('profiles').upsert({
        'id': user.id,
        'email': user.email,
        'first_name': user.firstName,
        'last_name': user.lastName,
        'phone_number': user.phoneNumber,
        'age': user.age,
        'occupation': user.occupation,
        'balance': user.balance,
        'profile_image_url': user.profileImageUrl,
        'updated_at': DateTime.now().toIso8601String(),
      });
      return const ApiResults.success(null);
    });
  }

  @override
  Future<ApiResults<UserEntity>> getProfile(String userId) async {
    return handleRequest(() async {
      final data = await _supabaseClient.from('profiles').select().eq('id', userId).single();

      // Basic mapping, assuming profiles table has these columns
      final user = UserEntity(
        id: data['id'],
        email: data['email'] ?? '',
        firstName: data['first_name'] ?? '',
        lastName: data['last_name'] ?? '',
        phoneNumber: data['phone_number'] ?? '',
        age: data['age'] ?? 0,
        occupation: data['occupation'] ?? '',
        balance: (data['balance'] ?? 0).toDouble(),
        profileImageUrl: data['profile_image_url'],
      );

      return ApiResults.success(user);
    });
  }

  @override
  Future<ApiResults<void>> updateProfile(UserEntity user) async {
    final logger = ref.read(loggerServiceProvider);
    logger.i("Updating profile for user: ${user.id}");

    return handleRequest(() async {
      // 1. Update the profiles table
      await _supabaseClient
          .from('profiles')
          .update({
            'first_name': user.firstName,
            'last_name': user.lastName,
            'phone_number': user.phoneNumber,
            'age': user.age,
            'occupation': user.occupation,
            'balance': user.balance,
            'profile_image_url': user.profileImageUrl,
            'updated_at': DateTime.now().toIso8601String(),
          })
          .eq('id', user.id);

      // 2. Update the user metadata in Auth so the session reflects the change
      await _supabaseClient.auth.updateUser(
        UserAttributes(
          data: {
            'first_name': user.firstName,
            'last_name': user.lastName,
            'phone_number': user.phoneNumber,
            'age': user.age,
            'occupation': user.occupation,
            'balance': user.balance,
            'profile_image_url': user.profileImageUrl,
          },
        ),
      );

      logger.i("Profile and Auth metadata updated successfully");
      return const ApiResults.success(null);
    });
  }
}
