import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:smarthaul/app/theme/tokens.dart';
import 'package:smarthaul/core/auth/sesi_provider.dart';
import 'package:smarthaul/core/ui/states/empty_state.dart';
import 'package:smarthaul/core/ui/states/error_state.dart';
import 'package:smarthaul/core/ui/states/loading_state.dart';
import 'package:smarthaul/core/ui/widgets/badge_status.dart';
import 'package:smarthaul/core/ui/widgets/grid_pencatat.dart';
import 'package:smarthaul/core/ui/widgets/kartu_angka.dart';
import 'package:smarthaul/core/ui/widgets/kerangka_adaptif.dart';
import 'package:smarthaul/features/parkir/data/repositori_parkir_provider.dart';
import 'package:smarthaul/features/parkir/domain/pencatat.dart';
import 'package:smarthaul/features/parkir/presentation/pencatat_provider.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

/// Pencatat gerbang KP (docs/06 P-03): pilih KP sekali, ketuk jenis × stiker,
/// undo 5 detik = kejadian balik. Mobile saja; fase aktif selalu tampil.
class PencatatPage extends ConsumerWidget {
  const new({super.key});

  Future<void> _ketuk(
    BuildContext context,
    WidgetRef ref,
    JenisKendaraan jenis,
    ZonaStiker stiker,
  ) async {
    final negara = ref.read(pencatatProvider);
    await ref.read(pencatatProvider.notifier).ketuk(jenis, stiker: stiker);
    if (!context.mounted) return;
    final masuk = negara.arah == MutasiParkirInputArahEnum.masuk;
    final jumlah = langkahUntuk(jenis);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${masuk ? "Masuk" : "Keluar"} $jumlah ${jenis.value} '
          'stiker ${stiker.nama} tercatat.',
        ),
        duration: const Duration(seconds: 5),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () async {
            final balik = await ref.read(pencatatProvider.notifier).undo();
            if (!context.mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  balik
                      ? 'Kejadian balik tercatat.'
                      : 'Jendela undo 5 detik sudah lewat.',
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pengguna = ref.watch(sesiProvider).value;
    if (pengguna == null) return const LoadingState();

    final kantongAsync = ref.watch(kantongParkirProvider);
    final stikerAsync = ref.watch(zonaStikerProvider);
    final haulAsync = ref.watch(haulAktifProvider);
    final tertundaAsync = ref.watch(tertundaPerKantongProvider);

    Widget body;
    if (kantongAsync.isLoading ||
        stikerAsync.isLoading ||
        haulAsync.isLoading ||
        tertundaAsync.isLoading) {
      body = const LoadingState();
    } else if (kantongAsync.hasError ||
        stikerAsync.hasError ||
        haulAsync.hasError ||
        tertundaAsync.hasError) {
      body = ErrorState(
        pesan: 'Gagal membuka data lokal.',
        onCobaLagi: () => ref.invalidate(repositoriParkirProvider),
      );
    } else {
      final kantong = (kantongAsync.value ?? [])
          .where((k) => k.aktif != false)
          .toList();
      final stiker = stikerAsync.value ?? [];
      final haul = haulAsync.value;
      final tertunda = tertundaAsync.value ?? {};
      if (kantong.isEmpty) {
        body = EmptyState(
          ikon: Icons.local_parking,
          judul: 'Belum ada kantong parkir',
          pesan: 'Data muncul setelah sinkron.',
          aksiLabel: 'Kembali',
          onAksi: () => context.go('/'),
        );
      } else {
        body = _IsiPencatat(
          kantong: kantong,
          stiker: stiker,
          haul: haul,
          tertunda: tertunda,
          onKetuk: (jenis, s) => _ketuk(context, ref, jenis, s),
        );
      }
    }

    return KerangkaAdaptif(
      pengguna: pengguna,
      judul: 'Pencatat gerbang',
      body: body,
    );
  }
}

class _IsiPencatat extends ConsumerWidget {
  const new({
    required this.kantong,
    required this.stiker,
    required this.haul,
    required this.tertunda,
    required this.onKetuk,
  });

  final List<KantongParkir> kantong;
  final List<ZonaStiker> stiker;
  final Haul? haul;
  final Map<String, int> tertunda;
  final void Function(JenisKendaraan jenis, ZonaStiker stiker) onKetuk;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final negara = ref.watch(pencatatProvider);
    final fase = haul?.faseAktif;
    final kp = negara.kantong;
    final teks = Theme.of(context).textTheme;

    final terisiServer = kp == null
        ? 0
        : (kp.terisi.bus ?? 0) + (kp.terisi.r4 ?? 0) + (kp.terisi.r2 ?? 0);
    final delta = kp == null ? 0 : (tertunda[kp.id] ?? 0);

    return ListView(
      padding: const EdgeInsets.all(Token.spasiHalaman),
      children: [
        if (fase == null)
          Card(
            color: Theme.of(context).colorScheme.errorContainer,
            child: Padding(
              padding: const EdgeInsets.all(Token.spasiHalaman),
              child: Text(
                'Fase haul belum ditetapkan. Pencatatan dibuka setelah '
                'admin menetapkan fase aktif.',
                style: teks.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onErrorContainer,
                ),
              ),
            ),
          )
        else
          Align(
            alignment: Alignment.centerLeft,
            child: BadgeStatus.baik(label: 'Fase ${fase.value}'),
          ),
        const SizedBox(height: Token.jarakKartu),
        DropdownMenu<KantongParkir>(
          initialSelection: kp,
          label: const Text('Kantong parkir'),
          dropdownMenuEntries: [
            for (final k in kantong)
              DropdownMenuEntry(value: k, label: '${k.kode} — ${k.nama}'),
          ],
          onSelected: (k) {
            if (k != null) ref.read(pencatatProvider.notifier).pilihKantong(k);
          },
        ),
        const SizedBox(height: Token.jarakKartu),
        if (kp == null)
          Text('Pilih kantong parkir untuk mulai mencatat.',
              style: teks.bodyMedium)
        else ...[
          KartuAngka(
            label: 'Terisi ${kp.kode}',
            nilai: terisiServer,
            tertunda: delta,
          ),
          if (delta < 0)
            Text('$delta belum terkirim', style: teks.labelMedium),
          const SizedBox(height: Token.jarakKartu),
          SegmentedButton<MutasiParkirInputArahEnum>(
            segments: const [
              ButtonSegment(
                value: MutasiParkirInputArahEnum.masuk,
                label: Text('Masuk'),
                icon: Icon(Icons.login),
              ),
              ButtonSegment(
                value: MutasiParkirInputArahEnum.keluar,
                label: Text('Keluar'),
                icon: Icon(Icons.logout),
              ),
            ],
            selected: {negara.arah},
            onSelectionChanged: (s) =>
                ref.read(pencatatProvider.notifier).setArah(s.first),
          ),
          const SizedBox(height: Token.jarakKartu),
          GridPencatat(
            stiker: stiker,
            arah: negara.arah,
            enabled: fase != null,
            onKetuk: onKetuk,
          ),
        ],
      ],
    );
  }
}
