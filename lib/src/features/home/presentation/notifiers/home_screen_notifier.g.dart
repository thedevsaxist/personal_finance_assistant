// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_screen_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HomeScreenNotifier)
const homeScreenProvider = HomeScreenNotifierProvider._();

final class HomeScreenNotifierProvider
    extends $NotifierProvider<HomeScreenNotifier, HomeState> {
  const HomeScreenNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeScreenProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeScreenNotifierHash();

  @$internal
  @override
  HomeScreenNotifier create() => HomeScreenNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HomeState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HomeState>(value),
    );
  }
}

String _$homeScreenNotifierHash() =>
    r'004262e56fd75ce746f09fb2dd15871472243b95';

abstract class _$HomeScreenNotifier extends $Notifier<HomeState> {
  HomeState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<HomeState, HomeState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<HomeState, HomeState>,
              HomeState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
