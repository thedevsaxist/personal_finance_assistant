// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_repo_impl.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProfileRepoImpl)
const profileRepoImplProvider = ProfileRepoImplProvider._();

final class ProfileRepoImplProvider
    extends $NotifierProvider<ProfileRepoImpl, ProfileRepoImpl> {
  const ProfileRepoImplProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profileRepoImplProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profileRepoImplHash();

  @$internal
  @override
  ProfileRepoImpl create() => ProfileRepoImpl();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProfileRepoImpl value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProfileRepoImpl>(value),
    );
  }
}

String _$profileRepoImplHash() => r'61e999727774aab74c349c0faee9199985b4c8db';

abstract class _$ProfileRepoImpl extends $Notifier<ProfileRepoImpl> {
  ProfileRepoImpl build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<ProfileRepoImpl, ProfileRepoImpl>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ProfileRepoImpl, ProfileRepoImpl>,
              ProfileRepoImpl,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
