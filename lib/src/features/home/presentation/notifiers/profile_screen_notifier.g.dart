// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_screen_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProfileScreenNotifier)
const profileScreenProvider = ProfileScreenNotifierProvider._();

final class ProfileScreenNotifierProvider
    extends $NotifierProvider<ProfileScreenNotifier, void> {
  const ProfileScreenNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profileScreenProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profileScreenNotifierHash();

  @$internal
  @override
  ProfileScreenNotifier create() => ProfileScreenNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$profileScreenNotifierHash() =>
    r'4700d2cfdd66db5c4c54e0ff4844a530bccfaf55';

abstract class _$ProfileScreenNotifier extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  void runBuild() {
    build();
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    element.handleValue(ref, null);
  }
}
