import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:smarthaul/core/auth/sesi_provider.dart';
import 'package:smarthaul/core/ui/states/empty_state.dart';
import 'package:smarthaul/core/ui/states/loading_state.dart';
import 'package:smarthaul/core/ui/widgets/kerangka_adaptif.dart';
import 'package:smarthaul/features/auth/domain/menu_peran.dart';

/// Tujuan menu modul yang halamannya dibangun pada fase berikutnya
/// (P3+). Menampilkan state kosong yang jujur, bukan halaman palsu.
class ModulPage extends ConsumerWidget {
  const new({required this.slug, super.key});

  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pengguna = ref.watch(sesiProvider).value;
    if (pengguna == null) return const LoadingState();
    final rute = '/modul/$slug';
    final item = _cari(menuUntuk(pengguna, web: kIsWeb), rute);
    return KerangkaAdaptif(
      pengguna: pengguna,
      judul: item?.label ?? 'Modul',
      body: EmptyState(
        ikon: item?.ikon ?? Icons.construction,
        judul: 'Modul ${item?.label ?? slug} belum tersedia di versi ini',
        pesan: 'Halaman ini hadir pada pembaruan berikutnya.',
        aksiLabel: 'Kembali',
        onAksi: () => context.go('/'),
      ),
    );
  }

  static ItemMenu? _cari(List<ItemMenu> menu, String rute) {
    for (final m in menu) {
      if (m.rute == rute) return m;
      final anak = _cari(m.anak, rute);
      if (anak != null) return anak;
    }
    return null;
  }
}

/// petugas multi-modul → tab (docs/05).
class ModulTabsPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pengguna = ref.watch(sesiProvider).value;
    if (pengguna == null) return const LoadingState();
    final modul = menuUntuk(pengguna, web: kIsWeb)
        .where((m) => m.rute.startsWith('/modul/'))
        .toList();
    return KerangkaAdaptif(
      pengguna: pengguna,
      judul: 'Modul',
      body: DefaultTabController(
        length: modul.length,
        child: Column(
          children: [
            TabBar(
              isScrollable: true,
              tabs: [for (final m in modul) Tab(text: m.label)],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  for (final m in modul)
                    EmptyState(
                      ikon: m.ikon,
                      judul: 'Modul ${m.label} belum tersedia di versi ini',
                      pesan: 'Halaman ini hadir pada pembaruan berikutnya.',
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
