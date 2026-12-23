// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repositori_parkir_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(repositoriParkir)
final repositoriParkirProvider = RepositoriParkirProvider._();

final class RepositoriParkirProvider
    extends
        $FunctionalProvider<
          AsyncValue<RepositoriParkir>,
          RepositoriParkir,
          FutureOr<RepositoriParkir>
        >
    with $FutureModifier<RepositoriParkir>, $FutureProvider<RepositoriParkir> {
  RepositoriParkirProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'repositoriParkirProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$repositoriParkirHash();

  @$internal
  @override
  $FutureProviderElement<RepositoriParkir> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<RepositoriParkir> create(Ref ref) {
    return repositoriParkir(ref);
  }
}

String _$repositoriParkirHash() => r'd46d5a27512d8608affad0a7e2449bc7a4900289';

@ProviderFor(kantongParkir)
final kantongParkirProvider = KantongParkirProvider._();

final class KantongParkirProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<KantongParkir>>,
          List<KantongParkir>,
          Stream<List<KantongParkir>>
        >
    with
        $FutureModifier<List<KantongParkir>>,
        $StreamProvider<List<KantongParkir>> {
  KantongParkirProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'kantongParkirProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$kantongParkirHash();

  @$internal
  @override
  $StreamProviderElement<List<KantongParkir>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<KantongParkir>> create(Ref ref) {
    return kantongParkir(ref);
  }
}

String _$kantongParkirHash() => r'4b34e1fc8b0812fedc369e8209eb215ab5821e74';

@ProviderFor(zonaStiker)
final zonaStikerProvider = ZonaStikerProvider._();

final class ZonaStikerProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ZonaStiker>>,
          List<ZonaStiker>,
          Stream<List<ZonaStiker>>
        >
    with $FutureModifier<List<ZonaStiker>>, $StreamProvider<List<ZonaStiker>> {
  ZonaStikerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'zonaStikerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$zonaStikerHash();

  @$internal
  @override
  $StreamProviderElement<List<ZonaStiker>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<ZonaStiker>> create(Ref ref) {
    return zonaStiker(ref);
  }
}

String _$zonaStikerHash() => r'ed5d3e25883bdc785daa3f0cce31402789bdb8e1';

@ProviderFor(haulAktif)
final haulAktifProvider = HaulAktifProvider._();

final class HaulAktifProvider
    extends $FunctionalProvider<AsyncValue<Haul?>, Haul?, Stream<Haul?>>
    with $FutureModifier<Haul?>, $StreamProvider<Haul?> {
  HaulAktifProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'haulAktifProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$haulAktifHash();

  @$internal
  @override
  $StreamProviderElement<Haul?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Haul?> create(Ref ref) {
    return haulAktif(ref);
  }
}

String _$haulAktifHash() => r'e62f1b616a8e06d65d396f208e6351c0ff22eaa1';

@ProviderFor(tertundaPerKantong)
final tertundaPerKantongProvider = TertundaPerKantongProvider._();

final class TertundaPerKantongProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, int>>,
          Map<String, int>,
          Stream<Map<String, int>>
        >
    with $FutureModifier<Map<String, int>>, $StreamProvider<Map<String, int>> {
  TertundaPerKantongProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tertundaPerKantongProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tertundaPerKantongHash();

  @$internal
  @override
  $StreamProviderElement<Map<String, int>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Map<String, int>> create(Ref ref) {
    return tertundaPerKantong(ref);
  }
}

String _$tertundaPerKantongHash() =>
    r'866afc54675c7feabc8d1c503e5e9dca6c7f5a9c';
