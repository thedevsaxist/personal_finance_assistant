// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LoginScreenNotifier)
const loginScreenProvider = LoginScreenNotifierProvider._();

final class LoginScreenNotifierProvider
    extends $NotifierProvider<LoginScreenNotifier, LoginState> {
  const LoginScreenNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loginScreenProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loginScreenNotifierHash();

  @$internal
  @override
  LoginScreenNotifier create() => LoginScreenNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LoginState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LoginState>(value),
    );
  }
}

String _$loginScreenNotifierHash() =>
    r'444f141ea8c96ef69ea267cb833f949fee12d7af';

abstract class _$LoginScreenNotifier extends $Notifier<LoginState> {
  LoginState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<LoginState, LoginState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LoginState, LoginState>,
              LoginState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
