// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reset_password_usecase.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(resetPasswordUsecase)
const resetPasswordUsecaseProvider = ResetPasswordUsecaseProvider._();

final class ResetPasswordUsecaseProvider
    extends
        $FunctionalProvider<
          AsyncValue<ResetPasswordUsecase>,
          ResetPasswordUsecase,
          FutureOr<ResetPasswordUsecase>
        >
    with
        $FutureModifier<ResetPasswordUsecase>,
        $FutureProvider<ResetPasswordUsecase> {
  const ResetPasswordUsecaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'resetPasswordUsecaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$resetPasswordUsecaseHash();

  @$internal
  @override
  $FutureProviderElement<ResetPasswordUsecase> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ResetPasswordUsecase> create(Ref ref) {
    return resetPasswordUsecase(ref);
  }
}

String _$resetPasswordUsecaseHash() =>
    r'e077e4af7232b2942ac18b328d941f4eb231247c';
