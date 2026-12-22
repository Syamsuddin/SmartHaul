import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smarthaul/app/theme/tokens.dart';
import 'package:smarthaul/core/auth/sesi_provider.dart';
import 'package:smarthaul/core/sync/sync_provider.dart';
import 'package:smarthaul/core/ui/format.dart';
import 'package:smarthaul/core/ui/states/empty_state.dart';
import 'package:smarthaul/core/ui/states/error_state.dart';
import 'package:smarthaul/core/ui/states/loading_state.dart';
import 'package:smarthaul/core/ui/widgets/badge_status.dart';
import 'package:smarthaul/core/ui/widgets/kerangka_adaptif.dart';
import 'package:smarthaul/features/sync/data/repositori_status_sync_provider.dart';
import 'package:smarthaul/features/sync/domain/item_antrean.dart';

/// Status sinkronisasi (docs/26 pola detail): antrean, ditolak dengan
/// pesan kontrak, Kirim sekarang. Web: online-only tanpa antrean.
class StatusSinkronisasiPage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pengguna = ref.watch(sesiProvider).value;
    if (pengguna == null) return const LoadingState();

    return KerangkaAdaptif(
      pengguna: pengguna,
      judul: 'Status sinkronisasi',
      body: kIsWeb
          ? const EmptyState(
              ikon: Icons.cloud_done,
              judul: 'Versi web bekerja online',
              pesan: 'Tidak ada antrean lokal di web.',
            )
          : _IsiMobile(ref: ref),
    );
  }
}

class _IsiMobile extends StatelessWidget {
  const new({required this.ref});

  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final status = ref.watch(statusSyncProvider);
    final antrean = ref.watch(repositoriStatusSyncProvider);
    final worker = ref.watch(syncWorkerProvider).value;

    return antrean.when(
      loading: () => const LoadingState(),
      error: (e, _) => ErrorState(
        pesan: 'Gagal membuka antrean lokal.',
        onCobaLagi: () => ref.invalidate(repositoriStatusSyncProvider),
      ),
      data: (repo) => StreamBuilder<List<ItemAntrean>>(
        stream: repo.pantauAntrean(),
        builder: (context, cuplikan) {
          if (!cuplikan.hasData) return const LoadingState();
          final items = cuplikan.data!;
          final sedangKirim = status.value?.sedangKirim ?? false;
          final terakhir = status.value?.terakhirPull;
          final teksTerakhir =
              terakhir != null ? Format.tanggal(terakhir) : 'belum pernah';
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(Token.spasiHalaman),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Terakhir diambil: $teksTerakhir',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                    FilledButton.tonal(
                      onPressed: sedangKirim
                          ? null
                          : () => worker?.kirimSekarang(),
                      child: const Text('Kirim sekarang'),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: items.isEmpty
                    ? const EmptyState(
                        ikon: Icons.cloud_done,
                        judul: 'Tidak ada antrean',
                        pesan: 'Semua catatan sudah tersimpan di server.',
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.symmetric(
                          horizontal: Token.spasiHalaman,
                        ),
                        itemCount: items.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: Token.jarakKartu),
                        itemBuilder: (context, i) => _KartuItem(items[i]),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _KartuItem extends StatelessWidget {
  const new(this.item);

  final ItemAntrean item;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Token.spasiHalaman),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(item.jenis, style: teks.titleMedium)),
                switch (item.status) {
                  'antre' => const BadgeStatus.perhatian(label: 'antre'),
                  'terkirim' => const BadgeStatus.baik(label: 'terkirim'),
                  'duplikat' => const BadgeStatus.baik(label: 'duplikat'),
                  _ => const BadgeStatus.bahaya(label: 'ditolak'),
                },
              ],
            ),
            const SizedBox(height: Token.spasiSatuan),
            Text(Format.tanggal(item.waktu), style: teks.labelSmall),
            if (item.status == 'ditolak' && item.pesanError != null) ...[
              const SizedBox(height: Token.spasiSatuan * 2),
              Text(
                item.pesanError!,
                style: teks.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
            ],
            if (item.status == 'antre' && item.percobaan > 0)
              Text('Percobaan ke-${item.percobaan}', style: teks.labelSmall),
          ],
        ),
      ),
    );
  }
}
