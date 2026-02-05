// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'log_out_usecase.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(logOutUsecase)
const logOutUsecaseProvider = LogOutUsecaseProvider._();

final class LogOutUsecaseProvider
    extends
        $FunctionalProvider<
          AsyncValue<LogOutUsecase>,
          LogOutUsecase,
          FutureOr<LogOutUsecase>
        >
    with $FutureModifier<LogOutUsecase>, $FutureProvider<LogOutUsecase> {
  const LogOutUsecaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'logOutUsecaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$logOutUsecaseHash();

  @$internal
  @override
  $FutureProviderElement<LogOutUsecase> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<LogOutUsecase> create(Ref ref) {
    return logOutUsecase(ref);
  }
}

String _$logOutUsecaseHash() => r'a88b45047be42c0ea113d902fa28700102ac448d';
