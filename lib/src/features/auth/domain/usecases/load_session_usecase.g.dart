// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'load_session_usecase.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(loadSessionUsecase)
const loadSessionUsecaseProvider = LoadSessionUsecaseProvider._();

final class LoadSessionUsecaseProvider
    extends
        $FunctionalProvider<
          AsyncValue<LoadSessionUsecase>,
          LoadSessionUsecase,
          FutureOr<LoadSessionUsecase>
        >
    with
        $FutureModifier<LoadSessionUsecase>,
        $FutureProvider<LoadSessionUsecase> {
  const LoadSessionUsecaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loadSessionUsecaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loadSessionUsecaseHash();

  @$internal
  @override
  $FutureProviderElement<LoadSessionUsecase> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<LoadSessionUsecase> create(Ref ref) {
    return loadSessionUsecase(ref);
  }
}

String _$loadSessionUsecaseHash() =>
    r'8f1f64b9aee02e995112ba6648ae6526f2f713b6';
