import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:personal_finance_assistant/src/features/auth/data/data_sources/session_manager.dart';
import 'package:personal_finance_assistant/src/features/auth/data/models/auth_session_state.dart';

import 'package:personal_finance_assistant/src/features/auth/domain/usecases/update_profile_usecase.dart';
import 'package:personal_finance_assistant/src/core/network/supabase_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:personal_finance_assistant/src/core/core.dart';

part 'profile_screen_notifier.g.dart';

@riverpod
class ProfileScreenNotifier extends _$ProfileScreenNotifier {
  SessionManager? _sessionManager;

  UpdateProfileUsecase? _updateProfileUsecase;
  late SupabaseClient _supabaseClient;
  LoggerService? _logger;

  @override
  void build() {
    _sessionManager = ref.watch(sessionManagerProvider.notifier);
    _updateProfileUsecase = ref.watch(updateProfileUsecaseProvider);
    _supabaseClient = ref.watch(supabaseClientProvider);
    _logger = ref.watch(loggerServiceProvider);
  }

  void logOut() => _sessionManager?.logout();

  Future<void> deleteAccount() async {
    await _sessionManager?.deleteAccount();
  }

  Future<void> updateProfileImage() async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery, imageQuality: 50);

    if (!ref.mounted) return;
    if (image == null) {
      _logger?.i("User cancelled image selection");
      return;
    }

    final user = _supabaseClient.auth.currentUser;
    if (user == null) {
      _logger?.e("No current user found when updating profile image");
      return;
    }

    final file = File(image.path);
    final fileName = '${user.id}_${DateTime.now().millisecondsSinceEpoch}.jpg';
    final path = 'avatars/$fileName';

    try {
      _logger?.i("Uploading image to Supabase Storage: $path");
      await _supabaseClient.storage.from('avatars').upload(path, file, fileOptions: const FileOptions(upsert: true));

      if (!ref.mounted) return;
      final imageUrl = _supabaseClient.storage.from('avatars').getPublicUrl(path);
      _logger?.i("Image uploaded successfully. URL: $imageUrl");

      // Update User Profile
      final authData = ref.read(sessionManagerProvider).asData;
      if (authData != null) {
        await authData.value.when(
          authenticated: (session) async {
            _logger?.i("Updating profile data for user: ${session.user.id}");
            final updatedUser = session.user.copyWith(profileImageUrl: imageUrl);
            final result = await _updateProfileUsecase?.call(updatedUser);

            if (!ref.mounted) return;
            result?.when(
              success: (_) {
                _logger?.i("Profile updated successfully, invalidating session...");
                ref.invalidate(sessionManagerProvider);
              },
              failure: (error) {
                _logger?.e("Failed to update profile: ${error.message}");
              },
            );
          },
          unauthenticated: () async {
            _logger?.e("User became unauthenticated during profile update");
          },
        );
      } else {
        _logger?.e("SessionManager state is null");
      }
    } catch (e, st) {
      if (ref.mounted) {
        _logger?.e("Error updating profile image: $e", e, st);
      }
    }
  }
}
