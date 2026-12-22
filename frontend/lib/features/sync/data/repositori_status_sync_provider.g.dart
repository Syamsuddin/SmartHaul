// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repositori_status_sync_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(repositoriStatusSync)
final repositoriStatusSyncProvider = RepositoriStatusSyncProvider._();

final class RepositoriStatusSyncProvider
    extends
        $FunctionalProvider<
          AsyncValue<RepositoriStatusSync>,
          RepositoriStatusSync,
          FutureOr<RepositoriStatusSync>
        >
    with
        $FutureModifier<RepositoriStatusSync>,
        $FutureProvider<RepositoriStatusSync> {
  RepositoriStatusSyncProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'repositoriStatusSyncProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$repositoriStatusSyncHash();

  @$internal
  @override
  $FutureProviderElement<RepositoriStatusSync> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<RepositoriStatusSync> create(Ref ref) {
    return repositoriStatusSync(ref);
  }
}

String _$repositoriStatusSyncHash() =>
    r'463cd0a268d85264115e625656a4051f58a34629';
