import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:smarthaul/app/theme/tokens.dart';
import 'package:smarthaul/core/sync/status_sync.dart';
import 'package:smarthaul/core/sync/sync_provider.dart';
import 'package:smarthaul/core/ui/widgets/banner_sinkron.dart';
import 'package:smarthaul/features/auth/domain/menu_peran.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

/// Breakpoint M3 (docs/26): <600 bottom bar/drawer, 600–839 rail,
/// ≥840 sidebar permanen.
class KerangkaAdaptif extends ConsumerWidget {
  const new({
    required this.pengguna,
    required this.judul,
    required this.body,
    super.key,
  });

  final Pengguna pengguna;
  final String judul;
  final Widget body;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final menu = menuUntuk(pengguna, web: kIsWeb);
    final lokasi = GoRouterState.of(context).uri.toString();
    final status =
        ref.watch(statusSyncProvider).value ?? const StatusSync();
    final worker = ref.watch(syncWorkerProvider).value;

    final banner = kIsWeb
        ? const SizedBox.shrink()
        : BannerSinkron(
            status: status,
            onKirimSekarang: () => worker?.kirimSekarang(),
          );

    return LayoutBuilder(
      builder: (context, kendala) {
        final lebar = kendala.maxWidth;
        if (lebar >= Token.mediumMaks) {
          return Scaffold(
            appBar: AppBar(title: Text(judul)),
            body: Row(
              children: [
                SizedBox(
                  width: 280,
                  child: _DaftarMenu(menu: menu, lokasi: lokasi),
                ),
                const VerticalDivider(width: 1),
                Expanded(
                  child: Column(
                    children: [banner, Expanded(child: body)],
                  ),
                ),
              ],
            ),
          );
        }
        if (lebar >= Token.compactMaks) {
          return Scaffold(
            appBar: AppBar(title: Text(judul)),
            body: Row(
              children: [
                _Rail(menu: menu, lokasi: lokasi),
                const VerticalDivider(width: 1),
                Expanded(
                  child: Column(
                    children: [banner, Expanded(child: body)],
                  ),
                ),
              ],
            ),
          );
        }
        final pakaiBottomBar = pengguna.peran == Peran.petugas ||
            pengguna.peran == Peran.relawan;
        if (pakaiBottomBar) {
          final destinasi = _destinasiBottomBar(menu, pengguna.peran);
          final terpilih = _indexTerpilih(destinasi, lokasi);
          return Scaffold(
            appBar: AppBar(title: Text(judul)),
            body: Column(
              children: [banner, Expanded(child: body)],
            ),
            bottomNavigationBar: NavigationBar(
              selectedIndex: terpilih < 0 ? 0 : terpilih,
              onDestinationSelected: (i) => context.go(destinasi[i].rute),
              destinations: [
                for (final d in destinasi)
                  NavigationDestination(icon: Icon(d.ikon), label: d.label),
              ],
            ),
          );
        }
        return Scaffold(
          appBar: AppBar(title: Text(judul)),
          drawer: Drawer(
            child: SafeArea(child: _DaftarMenu(menu: menu, lokasi: lokasi)),
          ),
          body: Column(
            children: [banner, Expanded(child: body)],
          ),
        );
      },
    );
  }

  /// petugas ≤ 3 tujuan; multi-modul → tab (docs/05). relawan tepat 5.
  /// "Buat laporan" aksi langsung, bukan tab modul.
  static List<ItemMenu> _destinasiBottomBar(List<ItemMenu> menu, Peran peran) {
    if (peran == Peran.relawan || menu.length <= 3) return menu;
    bool modul(ItemMenu m) =>
        m.rute.startsWith('/modul/') && m.label != 'Buat laporan';
    final jumlahModul = menu.where(modul).length;
    if (jumlahModul > 1) {
      return [
        const ItemMenu(label: 'Modul', ikon: Icons.apps, rute: '/modul'),
        ...menu.where((m) => !modul(m)),
      ];
    }
    return menu.take(3).toList();
  }

  static int _indexTerpilih(List<ItemMenu> destinasi, String lokasi) {
    for (var i = 0; i < destinasi.length; i++) {
      if (lokasi == destinasi[i].rute ||
          (destinasi[i].rute == '/modul' && lokasi.startsWith('/modul/'))) {
        return i;
      }
    }
    return -1;
  }
}

class _Rail extends StatelessWidget {
  const new({required this.menu, required this.lokasi});

  final List<ItemMenu> menu;
  final String lokasi;

  @override
  Widget build(BuildContext context) {
    var terpilih = 0;
    for (var i = 0; i < menu.length; i++) {
      if (lokasi.startsWith(menu[i].rute)) terpilih = i;
    }
    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: MediaQuery.of(context).size.height - kToolbarHeight,
        ),
        child: IntrinsicHeight(
          child: NavigationRail(
            selectedIndex: terpilih,
            labelType: NavigationRailLabelType.all,
            onDestinationSelected: (i) => context.go(menu[i].rute),
            destinations: [
              for (final m in menu)
                NavigationRailDestination(
                  icon: Icon(m.ikon),
                  label: Text(m.label, overflow: TextOverflow.ellipsis),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DaftarMenu extends StatelessWidget {
  const new({required this.menu, required this.lokasi});

  final List<ItemMenu> menu;
  final String lokasi;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: Token.spasiSatuan * 2),
      children: [
        for (final m in menu)
          if (m.anak.isEmpty)
            ListTile(
              leading: Icon(m.ikon),
              title: Text(m.label),
              selected: lokasi == m.rute,
              onTap: () {
                Navigator.of(context).maybePop();
                context.go(m.rute);
              },
            )
          else
            ExpansionTile(
              leading: Icon(m.ikon),
              title: GestureDetector(
                onTap: () {
                  Navigator.of(context).maybePop();
                  context.go(m.rute);
                },
                child: Text(m.label),
              ),
              initiallyExpanded: m.anak.any((a) => lokasi == a.rute),
              children: [
                for (final a in m.anak)
                  ListTile(
                    title: Text(a.label),
                    dense: true,
                    selected: lokasi == a.rute,
                    onTap: () {
                      Navigator.of(context).maybePop();
                      context.go(a.rute);
                    },
                  ),
              ],
            ),
      ],
    );
  }
}
