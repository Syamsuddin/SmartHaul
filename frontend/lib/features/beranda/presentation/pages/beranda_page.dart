import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smarthaul/app/theme/tokens.dart';
import 'package:smarthaul/core/auth/sesi_provider.dart';
import 'package:smarthaul/core/sync/status_sync.dart';
import 'package:smarthaul/core/sync/sync_provider.dart';
import 'package:smarthaul/core/ui/format.dart';
import 'package:smarthaul/core/ui/states/error_state.dart';
import 'package:smarthaul/core/ui/states/loading_state.dart';
import 'package:smarthaul/core/ui/widgets/dialog_konfirmasi.dart';
import 'package:smarthaul/core/ui/widgets/kartu_angka.dart';
import 'package:smarthaul/core/ui/widgets/kerangka_adaptif.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

/// Layar kerja awal setelah masuk: profil + angka antrean + logout.
class BerandaPage extends ConsumerWidget {
  const new({super.key});

  Future<void> _keluar(BuildContext context, WidgetRef ref) async {
    final status =
        ref.read(statusSyncProvider).value ?? const StatusSync();
    if (!kIsWeb && status.antre > 0) {
      final yakin = await DialogKonfirmasi.tampil(
        context,
        judul: 'Keluar akun?',
        objek: '${Format.angka(status.antre)} catatan belum terkirim',
        konsekuensi:
            'Antrean dan data lokal di perangkat akan dihapus. '
            'Catatan yang belum terkirim tidak dapat dipulihkan.',
        labelAksi: 'Keluar',
      );
      if (!yakin) return;
    }
    await ref.read(sesiProvider.notifier).keluar();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pengguna = ref.watch(sesiProvider).value;
    if (pengguna == null) return const LoadingState();
    final statusAsync = ref.watch(statusSyncProvider);

    return KerangkaAdaptif(
      pengguna: pengguna,
      judul: 'SmartHaul',
      body: statusAsync.when(
        loading: () => const LoadingState(),
        error: (e, _) => ErrorState(
          pesan: 'Gagal membuka data lokal.',
          onCobaLagi: () => ref.invalidate(statusSyncProvider),
        ),
        data: (status) => ListView(
          padding: const EdgeInsets.all(Token.spasiHalaman),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(Token.spasiHalaman),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pengguna.nama,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: Token.spasiSatuan),
                    Text(
                      _keteranganPeran(pengguna),
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: Token.jarakKartu),
            if (!kIsWeb)
              Row(
                children: [
                  Expanded(
                    child: KartuAngka(
                      label: 'Belum terkirim',
                      nilai: status.antre,
                      diperbarui: status.terakhirPull,
                    ),
                  ),
                  Expanded(
                    child: KartuAngka(
                      label: 'Terkirim',
                      nilai: status.terkirim + status.duplikat,
                    ),
                  ),
                ],
              )
            else
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(Token.spasiHalaman),
                  child: Text(
                    'Versi web bekerja online; pencatatan offline '
                    'tersedia di aplikasi petugas.',
                  ),
                ),
              ),
            const SizedBox(height: Token.spasiHalaman * 2),
            OutlinedButton.icon(
              onPressed: () => _keluar(context, ref),
              icon: const Icon(Icons.logout),
              label: const Text('Keluar'),
            ),
          ],
        ),
      ),
    );
  }

  static String _keteranganPeran(Pengguna p) {
    switch (p.peran) {
      case Peran.admin:
        return 'Tim Induk — semua modul';
      case Peran.koordinator:
        return p.organisasiId != null
            ? 'Koordinator organisasi'
            : 'Koordinator zona koordinasi';
      case Peran.petugas:
        final modul = (p.modul ?? []).map((m) => m.value).join(', ');
        return 'Petugas — $modul';
      case Peran.relawan:
        return 'Relawan';
    }
  }
}
