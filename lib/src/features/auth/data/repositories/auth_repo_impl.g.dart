// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_repo_impl.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AuthRepoImpl)
const authRepoImplProvider = AuthRepoImplProvider._();

final class AuthRepoImplProvider
    extends $AsyncNotifierProvider<AuthRepoImpl, AuthRepoImpl> {
  const AuthRepoImplProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authRepoImplProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authRepoImplHash();

  @$internal
  @override
  AuthRepoImpl create() => AuthRepoImpl();
}

String _$authRepoImplHash() => r'b26743c55ec3316d7ef187d4eb80d086c0f53121';

abstract class _$AuthRepoImpl extends $AsyncNotifier<AuthRepoImpl> {
  FutureOr<AuthRepoImpl> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<AuthRepoImpl>, AuthRepoImpl>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AuthRepoImpl>, AuthRepoImpl>,
              AsyncValue<AuthRepoImpl>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
