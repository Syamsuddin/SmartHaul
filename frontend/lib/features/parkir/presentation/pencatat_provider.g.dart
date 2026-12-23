// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pencatat_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// State layar pencatat: KP terpilih, arah, dan ketukan terakhir untuk undo.
/// Pengiriman tetap milik SyncWorker (docs/08) — notifier hanya mengantre.

@ProviderFor(Pencatat)
final pencatatProvider = PencatatProvider._();

/// State layar pencatat: KP terpilih, arah, dan ketukan terakhir untuk undo.
/// Pengiriman tetap milik SyncWorker (docs/08) — notifier hanya mengantre.
final class PencatatProvider
    extends $NotifierProvider<Pencatat, NegaraPencatat> {
  /// State layar pencatat: KP terpilih, arah, dan ketukan terakhir untuk undo.
  /// Pengiriman tetap milik SyncWorker (docs/08) — notifier hanya mengantre.
  PencatatProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pencatatProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pencatatHash();

  @$internal
  @override
  Pencatat create() => Pencatat();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NegaraPencatat value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NegaraPencatat>(value),
    );
  }
}

String _$pencatatHash() => r'358309323a41232e4291a6a0921e519bf256e0ce';

/// State layar pencatat: KP terpilih, arah, dan ketukan terakhir untuk undo.
/// Pengiriman tetap milik SyncWorker (docs/08) — notifier hanya mengantre.

abstract class _$Pencatat extends $Notifier<NegaraPencatat> {
  NegaraPencatat build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NegaraPencatat, NegaraPencatat>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NegaraPencatat, NegaraPencatat>,
              NegaraPencatat,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
