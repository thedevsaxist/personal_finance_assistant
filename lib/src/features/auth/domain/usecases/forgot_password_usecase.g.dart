// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forgot_password_usecase.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(forgotPasswordUsecase)
const forgotPasswordUsecaseProvider = ForgotPasswordUsecaseProvider._();

final class ForgotPasswordUsecaseProvider
    extends
        $FunctionalProvider<
          AsyncValue<ForgotPasswordUsecase>,
          ForgotPasswordUsecase,
          FutureOr<ForgotPasswordUsecase>
        >
    with
        $FutureModifier<ForgotPasswordUsecase>,
        $FutureProvider<ForgotPasswordUsecase> {
  const ForgotPasswordUsecaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'forgotPasswordUsecaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$forgotPasswordUsecaseHash();

  @$internal
  @override
  $FutureProviderElement<ForgotPasswordUsecase> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ForgotPasswordUsecase> create(Ref ref) {
    return forgotPasswordUsecase(ref);
  }
}

String _$forgotPasswordUsecaseHash() =>
    r'37242628d8929fead8fd8e6d10e8611a49334248';
