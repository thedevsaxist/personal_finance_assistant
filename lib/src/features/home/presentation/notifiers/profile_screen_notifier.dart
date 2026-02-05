import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starter_kit_supabase_version/src/features/auth/data/data_sources/session_manager.dart';

part 'profile_screen_notifier.g.dart';

@riverpod
class ProfileScreenNotifier extends _$ProfileScreenNotifier {
  SessionManager? _sessionManager;

  @override
  void build() {
    _sessionManager = ref.watch(sessionManagerProvider.notifier);
  }

  void logOut() => _sessionManager?.logout();
}
