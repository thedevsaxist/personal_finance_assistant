// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_email_usecase.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(verifyEmailUsecase)
const verifyEmailUsecaseProvider = VerifyEmailUsecaseProvider._();

final class VerifyEmailUsecaseProvider
    extends
        $FunctionalProvider<
          AsyncValue<VerifyEmailUsecase>,
          VerifyEmailUsecase,
          FutureOr<VerifyEmailUsecase>
        >
    with
        $FutureModifier<VerifyEmailUsecase>,
        $FutureProvider<VerifyEmailUsecase> {
  const VerifyEmailUsecaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'verifyEmailUsecaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$verifyEmailUsecaseHash();

  @$internal
  @override
  $FutureProviderElement<VerifyEmailUsecase> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<VerifyEmailUsecase> create(Ref ref) {
    return verifyEmailUsecase(ref);
  }
}

String _$verifyEmailUsecaseHash() =>
    r'349946bc303115c792048183d70e72a71efdc6af';
