import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smarthaul/core/auth/sesi_provider.dart';
import 'package:smarthaul/features/auth/presentation/pages/masuk_page.dart';
import 'package:smarthaul/features/beranda/presentation/pages/beranda_page.dart';
import 'package:smarthaul/features/modul/presentation/pages/modul_page.dart';
import 'package:smarthaul/features/sync/presentation/pages/status_sinkronisasi_page.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

part 'router.g.dart';

/// Guard sesi: tanpa token → /masuk; sudah masuk → keluar dari /masuk.
/// Penegakan hak tetap milik backend (docs/05).
@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final sesi = ValueNotifier<AsyncValue<Pengguna?>>(const AsyncLoading());
  ref
    ..listen(
      sesiProvider,
      (_, berikutnya) => sesi.value = berikutnya,
      fireImmediately: true,
    )
    ..onDispose(sesi.dispose);

  return GoRouter(
    refreshListenable: sesi,
    initialLocation: '/',
    redirect: (context, state) {
      final nilai = sesi.value;
      if (nilai.isLoading) return null;
      final sudahMasuk = nilai.value != null;
      final diMasuk = state.matchedLocation == '/masuk';
      if (!sudahMasuk && !diMasuk) return '/masuk';
      if (sudahMasuk && diMasuk) return '/';
      return null;
    },
    routes: [
      GoRoute(
        path: '/masuk',
        builder: (_, _) => const MasukPage(),
      ),
      GoRoute(path: '/', builder: (_, _) => const BerandaPage()),
      GoRoute(
        path: '/status-sinkronisasi',
        builder: (_, _) => const StatusSinkronisasiPage(),
      ),
      GoRoute(path: '/modul', builder: (_, _) => const ModulTabsPage()),
      GoRoute(
        path: '/modul/:slug',
        builder: (_, state) =>
            ModulPage(slug: state.pathParameters['slug'] ?? ''),
      ),
    ],
  );
}
