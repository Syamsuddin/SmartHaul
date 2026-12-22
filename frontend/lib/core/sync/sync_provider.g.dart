// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(tarikData)
final tarikDataProvider = TarikDataProvider._();

final class TarikDataProvider
    extends
        $FunctionalProvider<
          AsyncValue<TarikData>,
          TarikData,
          FutureOr<TarikData>
        >
    with $FutureModifier<TarikData>, $FutureProvider<TarikData> {
  TarikDataProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tarikDataProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tarikDataHash();

  @$internal
  @override
  $FutureProviderElement<TarikData> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<TarikData> create(Ref ref) {
    return tarikData(ref);
  }
}

String _$tarikDataHash() => r'0192d2fbdb12a02d9297301619408cc615748ae1';

/// Web online-only tanpa antrean (docs/08): worker null di web.

@ProviderFor(syncWorker)
final syncWorkerProvider = SyncWorkerProvider._();

/// Web online-only tanpa antrean (docs/08): worker null di web.

final class SyncWorkerProvider
    extends
        $FunctionalProvider<
          AsyncValue<SyncWorker?>,
          SyncWorker?,
          FutureOr<SyncWorker?>
        >
    with $FutureModifier<SyncWorker?>, $FutureProvider<SyncWorker?> {
  /// Web online-only tanpa antrean (docs/08): worker null di web.
  SyncWorkerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncWorkerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncWorkerHash();

  @$internal
  @override
  $FutureProviderElement<SyncWorker?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SyncWorker?> create(Ref ref) {
    return syncWorker(ref);
  }
}

String _$syncWorkerHash() => r'4bc8d7dc3c2aad9a857b9d7cfd4f05f784a68928';

@ProviderFor(statusSync)
final statusSyncProvider = StatusSyncProvider._();

final class StatusSyncProvider
    extends
        $FunctionalProvider<
          AsyncValue<StatusSync>,
          StatusSync,
          Stream<StatusSync>
        >
    with $FutureModifier<StatusSync>, $StreamProvider<StatusSync> {
  StatusSyncProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'statusSyncProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$statusSyncHash();

  @$internal
  @override
  $StreamProviderElement<StatusSync> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<StatusSync> create(Ref ref) {
    return statusSync(ref);
  }
}

String _$statusSyncHash() => r'773472fd50aa305784372f73822cc5ab62291d7d';
