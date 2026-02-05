// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_up_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SignUpScreenNotifier)
const signUpScreenProvider = SignUpScreenNotifierProvider._();

final class SignUpScreenNotifierProvider
    extends $NotifierProvider<SignUpScreenNotifier, SignUpState> {
  const SignUpScreenNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signUpScreenProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signUpScreenNotifierHash();

  @$internal
  @override
  SignUpScreenNotifier create() => SignUpScreenNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SignUpState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SignUpState>(value),
    );
  }
}

String _$signUpScreenNotifierHash() =>
    r'879b47505359500265d9a855ebf6af0f8c1c9911';

abstract class _$SignUpScreenNotifier extends $Notifier<SignUpState> {
  SignUpState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<SignUpState, SignUpState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SignUpState, SignUpState>,
              SignUpState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
