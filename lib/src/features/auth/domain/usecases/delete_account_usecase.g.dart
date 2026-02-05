// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delete_account_usecase.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(deleteAccountUsecase)
const deleteAccountUsecaseProvider = DeleteAccountUsecaseProvider._();

final class DeleteAccountUsecaseProvider
    extends
        $FunctionalProvider<
          AsyncValue<DeleteAccountUsecase>,
          DeleteAccountUsecase,
          FutureOr<DeleteAccountUsecase>
        >
    with
        $FutureModifier<DeleteAccountUsecase>,
        $FutureProvider<DeleteAccountUsecase> {
  const DeleteAccountUsecaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deleteAccountUsecaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deleteAccountUsecaseHash();

  @$internal
  @override
  $FutureProviderElement<DeleteAccountUsecase> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DeleteAccountUsecase> create(Ref ref) {
    return deleteAccountUsecase(ref);
  }
}

String _$deleteAccountUsecaseHash() =>
    r'35d2ff860ea8895bd5386ba68c9573064ff75b30';
