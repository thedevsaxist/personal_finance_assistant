// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loading_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(GlobalLoading)
const globalLoadingProvider = GlobalLoadingProvider._();

final class GlobalLoadingProvider
    extends $NotifierProvider<GlobalLoading, int> {
  const GlobalLoadingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'globalLoadingProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$globalLoadingHash();

  @$internal
  @override
  GlobalLoading create() => GlobalLoading();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$globalLoadingHash() => r'b68cf2b593d418805111900b4911344fd4fbd66a';

abstract class _$GlobalLoading extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
