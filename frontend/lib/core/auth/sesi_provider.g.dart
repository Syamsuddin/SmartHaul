// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sesi_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(authRepository)
final authRepositoryProvider = AuthRepositoryProvider._();

final class AuthRepositoryProvider
    extends $FunctionalProvider<AuthRepository, AuthRepository, AuthRepository>
    with $Provider<AuthRepository> {
  AuthRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authRepositoryHash();

  @$internal
  @override
  $ProviderElement<AuthRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthRepository create(Ref ref) {
    return authRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthRepository>(value),
    );
  }
}

String _$authRepositoryHash() => r'e979e5cd3716134d1bcd2bf0614c427585dc1e95';

/// Sesi = profil pengguna aktif; null = belum masuk.
/// Pemulihan offline memakai salinan profil (docs/14: lanjut bekerja).

@ProviderFor(Sesi)
final sesiProvider = SesiProvider._();

/// Sesi = profil pengguna aktif; null = belum masuk.
/// Pemulihan offline memakai salinan profil (docs/14: lanjut bekerja).
final class SesiProvider extends $AsyncNotifierProvider<Sesi, Pengguna?> {
  /// Sesi = profil pengguna aktif; null = belum masuk.
  /// Pemulihan offline memakai salinan profil (docs/14: lanjut bekerja).
  SesiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sesiProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sesiHash();

  @$internal
  @override
  Sesi create() => Sesi();
}

String _$sesiHash() => r'4dcff7118d6dfe8a030aaff568303fdccadc5e4e';

/// Sesi = profil pengguna aktif; null = belum masuk.
/// Pemulihan offline memakai salinan profil (docs/14: lanjut bekerja).

abstract class _$Sesi extends $AsyncNotifier<Pengguna?> {
  FutureOr<Pengguna?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<Pengguna?>, Pengguna?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Pengguna?>, Pengguna?>,
              AsyncValue<Pengguna?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
