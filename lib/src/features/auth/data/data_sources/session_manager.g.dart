// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_manager.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SessionManager)
const sessionManagerProvider = SessionManagerProvider._();

final class SessionManagerProvider
    extends $AsyncNotifierProvider<SessionManager, AuthSessionState> {
  const SessionManagerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionManagerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionManagerHash();

  @$internal
  @override
  SessionManager create() => SessionManager();
}

String _$sessionManagerHash() => r'dd89b3b9f4e21fce8d7f55d649a2749afcbbe1be';

abstract class _$SessionManager extends $AsyncNotifier<AuthSessionState> {
  FutureOr<AuthSessionState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<AuthSessionState>, AuthSessionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AuthSessionState>, AuthSessionState>,
              AsyncValue<AuthSessionState>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
