// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_usecase.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(loginUsecase)
const loginUsecaseProvider = LoginUsecaseProvider._();

final class LoginUsecaseProvider
    extends
        $FunctionalProvider<
          AsyncValue<LoginUsecase>,
          LoginUsecase,
          FutureOr<LoginUsecase>
        >
    with $FutureModifier<LoginUsecase>, $FutureProvider<LoginUsecase> {
  const LoginUsecaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loginUsecaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loginUsecaseHash();

  @$internal
  @override
  $FutureProviderElement<LoginUsecase> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<LoginUsecase> create(Ref ref) {
    return loginUsecase(ref);
  }
}

String _$loginUsecaseHash() => r'7e1b1bd641eaceaa3e7acbc692c3b4eff29b4c32';
