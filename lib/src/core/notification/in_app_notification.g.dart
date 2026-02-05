// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'in_app_notification.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(InAppNotificationNotifier)
const inAppNotificationProvider = InAppNotificationNotifierProvider._();

final class InAppNotificationNotifierProvider
    extends
        $NotifierProvider<InAppNotificationNotifier, InAppNotificationFormat?> {
  const InAppNotificationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'inAppNotificationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$inAppNotificationNotifierHash();

  @$internal
  @override
  InAppNotificationNotifier create() => InAppNotificationNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InAppNotificationFormat? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InAppNotificationFormat?>(value),
    );
  }
}

String _$inAppNotificationNotifierHash() =>
    r'9edf7505670cea15c08bc55ed737c618bdce8322';

abstract class _$InAppNotificationNotifier
    extends $Notifier<InAppNotificationFormat?> {
  InAppNotificationFormat? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<InAppNotificationFormat?, InAppNotificationFormat?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<InAppNotificationFormat?, InAppNotificationFormat?>,
              InAppNotificationFormat?,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
