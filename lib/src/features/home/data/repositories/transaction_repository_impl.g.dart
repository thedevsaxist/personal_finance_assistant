// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_repository_impl.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TransactionRepositoryImpl)
const transactionRepositoryImplProvider = TransactionRepositoryImplProvider._();

final class TransactionRepositoryImplProvider
    extends
        $NotifierProvider<
          TransactionRepositoryImpl,
          TransactionRepositoryImpl
        > {
  const TransactionRepositoryImplProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'transactionRepositoryImplProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$transactionRepositoryImplHash();

  @$internal
  @override
  TransactionRepositoryImpl create() => TransactionRepositoryImpl();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TransactionRepositoryImpl value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TransactionRepositoryImpl>(value),
    );
  }
}

String _$transactionRepositoryImplHash() =>
    r'71e095dfcff997fe5757e2da2bff0c88d0a18624';

abstract class _$TransactionRepositoryImpl
    extends $Notifier<TransactionRepositoryImpl> {
  TransactionRepositoryImpl build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<TransactionRepositoryImpl, TransactionRepositoryImpl>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TransactionRepositoryImpl, TransactionRepositoryImpl>,
              TransactionRepositoryImpl,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
