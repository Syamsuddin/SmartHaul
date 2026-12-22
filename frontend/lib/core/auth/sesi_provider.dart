import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smarthaul/core/auth/auth_repository.dart';
import 'package:smarthaul/core/auth/klien_api.dart';
import 'package:smarthaul/core/auth/perangkat.dart';
import 'package:smarthaul/core/db/database_provider.dart';
import 'package:smarthaul/core/errors/galat_api.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

part 'sesi_provider.g.dart';

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) => AuthRepository(
      api: ref.watch(authApiProvider),
      storage: const FlutterSecureStorage(),
    );

/// Sesi = profil pengguna aktif; null = belum masuk.
/// Pemulihan offline memakai salinan profil (docs/14: lanjut bekerja).
@Riverpod(keepAlive: true)
class Sesi extends _$Sesi {
  @override
  Future<Pengguna?> build() async {
    final repo = ref.watch(authRepositoryProvider);
    final token = await repo.tokenTersimpan();
    if (token == null || token.isEmpty) return null;
    try {
      return await repo.me();
    } on GalatApi catch (g) {
      if (g.tidakSah) {
        await repo.hapusToken();
        return null;
      }
      if (g.jaringan) {
        return await repo.penggunaTersimpan();
      }
      rethrow;
    }
  }

  Future<void> masuk({
    required String login,
    required String password,
    String? captcha,
  }) async {
    state = const AsyncLoading();
    final repo = ref.read(authRepositoryProvider);
    try {
      final perangkat =
          await Perangkat(const FlutterSecureStorage()).label();
      final pengguna = await repo.masuk(
        login: login,
        password: password,
        perangkat: perangkat,
        captcha: captcha,
      );
      state = AsyncData(pengguna);
    } on GalatApi catch (g, st) {
      state = AsyncError(g, st);
    }
  }

  /// Dipanggil setelah DialogKonfirmasi menyebut jumlah antrean (P-01).
  Future<void> keluar() async {
    final repo = ref.read(authRepositoryProvider);
    await repo.keluar();
    if (!kIsWeb) {
      final db = await ref.read(databaseProvider.future);
      await db.acuanDao.hapusSemua();
      await db.antreanDao.hapusSemua();
      await db.metaSyncDao.kosongkan();
    }
    state = const AsyncData(null);
  }
}
