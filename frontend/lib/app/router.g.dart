// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'router.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Guard sesi: tanpa token → /masuk; sudah masuk → keluar dari /masuk.
/// Penegakan hak tetap milik backend (docs/05).

@ProviderFor(router)
final routerProvider = RouterProvider._();

/// Guard sesi: tanpa token → /masuk; sudah masuk → keluar dari /masuk.
/// Penegakan hak tetap milik backend (docs/05).

final class RouterProvider
    extends $FunctionalProvider<GoRouter, GoRouter, GoRouter>
    with $Provider<GoRouter> {
  /// Guard sesi: tanpa token → /masuk; sudah masuk → keluar dari /masuk.
  /// Penegakan hak tetap milik backend (docs/05).
  RouterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'routerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$routerHash();

  @$internal
  @override
  $ProviderElement<GoRouter> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GoRouter create(Ref ref) {
    return router(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoRouter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoRouter>(value),
    );
  }
}

String _$routerHash() => r'c283e912cc71dc4da846e26998d3c60dbca91158';
