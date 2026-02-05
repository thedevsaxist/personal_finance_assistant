// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'refresh_token_usecase.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(refreshTokenUsecase)
const refreshTokenUsecaseProvider = RefreshTokenUsecaseProvider._();

final class RefreshTokenUsecaseProvider
    extends
        $FunctionalProvider<
          AsyncValue<RefreshTokenUsecase>,
          RefreshTokenUsecase,
          FutureOr<RefreshTokenUsecase>
        >
    with
        $FutureModifier<RefreshTokenUsecase>,
        $FutureProvider<RefreshTokenUsecase> {
  const RefreshTokenUsecaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'refreshTokenUsecaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$refreshTokenUsecaseHash();

  @$internal
  @override
  $FutureProviderElement<RefreshTokenUsecase> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<RefreshTokenUsecase> create(Ref ref) {
    return refreshTokenUsecase(ref);
  }
}

String _$refreshTokenUsecaseHash() =>
    r'd538292506f0d9144ad30bea19af2e443ae8b7ed';
