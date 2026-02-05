// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signup_usecase.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(signupUsecase)
const signupUsecaseProvider = SignupUsecaseProvider._();

final class SignupUsecaseProvider
    extends
        $FunctionalProvider<
          AsyncValue<SignupUsecase>,
          SignupUsecase,
          FutureOr<SignupUsecase>
        >
    with $FutureModifier<SignupUsecase>, $FutureProvider<SignupUsecase> {
  const SignupUsecaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signupUsecaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signupUsecaseHash();

  @$internal
  @override
  $FutureProviderElement<SignupUsecase> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SignupUsecase> create(Ref ref) {
    return signupUsecase(ref);
  }
}

String _$signupUsecaseHash() => r'a1d1283129d13a3fd996c789b885a4c46ce91973';
