// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resend_otp_usecase.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(resendOtpUsecase)
const resendOtpUsecaseProvider = ResendOtpUsecaseProvider._();

final class ResendOtpUsecaseProvider
    extends
        $FunctionalProvider<
          AsyncValue<ResendOtpUsecase>,
          ResendOtpUsecase,
          FutureOr<ResendOtpUsecase>
        >
    with $FutureModifier<ResendOtpUsecase>, $FutureProvider<ResendOtpUsecase> {
  const ResendOtpUsecaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'resendOtpUsecaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$resendOtpUsecaseHash();

  @$internal
  @override
  $FutureProviderElement<ResendOtpUsecase> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ResendOtpUsecase> create(Ref ref) {
    return resendOtpUsecase(ref);
  }
}

String _$resendOtpUsecaseHash() => r'c78f44debd8b4ac19913279f3c2ffc448ff25c3f';
