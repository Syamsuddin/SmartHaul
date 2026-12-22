import 'package:alchemist/alchemist.dart';
import 'package:flutter/material.dart';
import 'package:smarthaul/core/auth/sesi_provider.dart';
import 'package:smarthaul/core/sync/status_sync.dart';
import 'package:smarthaul/core/sync/sync_provider.dart';
import 'package:smarthaul/features/auth/presentation/pages/masuk_page.dart';
import 'package:smarthaul/features/beranda/presentation/pages/beranda_page.dart';
import 'package:smarthaul/features/sync/data/repositori_status_sync_provider.dart';
import 'package:smarthaul/features/sync/domain/item_antrean.dart';
import 'package:smarthaul/features/sync/presentation/pages/status_sinkronisasi_page.dart';

import '../bantuan/palsu.dart';

/// Satu halaman per pola (docs/13): autentikasi, dasbor, detail.
/// Ukuran 360×800 (kompak) dan 1280×800 (expanded).
Future<void> main() async {
  const kompak = Size(360, 800);
  const lebar = Size(1280, 800);

  final pengguna = penggunaContoh();
  final overrides = [
    sesiProvider.overrideWith(() => SesiPalsu(awal: pengguna)),
    syncWorkerProvider.overrideWith((ref) async => null),
    statusSyncProvider.overrideWith(
      (ref) => Stream.value(const StatusSync(jumlah: {'antre': 2})),
    ),
  ];

  Widget beranda() => bungkusRute(const BerandaPage(), overrides: overrides);

  Widget status() => bungkusRute(
        const StatusSinkronisasiPage(),
        lokasi: '/status-sinkronisasi',
        overrides: [
          ...overrides,
          repositoriStatusSyncProvider.overrideWith(
            (ref) async => RepositoriPalsu([
              ItemAntrean(
                clientUuid: 'a',
                jenis: 'mutasi_parkir',
                waktu: DateTime.utc(2027, 12, 12, 2, 15),
                status: 'antre',
              ),
              ItemAntrean(
                clientUuid: 'b',
                jenis: 'laporan',
                waktu: DateTime.utc(2027, 12, 12, 2, 16),
                status: 'ditolak',
                pesanError: 'Periksa kembali isian yang ditandai.',
              ),
            ]),
          ),
        ],
      );

  Widget masuk() => bungkusRute(
        MasukPage(
          webOverride: true,
          captchaBuilder: (_) => Container(
            height: 78,
            color: const Color(0xFFF4FBF8),
            alignment: Alignment.center,
            child: const Text('captcha (contoh)'),
          ),
        ),
        lokasi: '/masuk',
        overrides: [sesiProvider.overrideWith(SesiPalsu.new)],
      );

  for (final pasangan in [
    ('masuk_pola_autentikasi', masuk),
    ('beranda_pola_dasbor', beranda),
    ('status_pola_detail', status),
  ]) {
    final nama = pasangan.$1;
    final bangun = pasangan.$2;
    await goldenTest(
      'Auth halaman $nama 360x800',
      fileName: '${nama}_360',
      builder: () => SizedBox.fromSize(size: kompak, child: bangun()),
    );
    await goldenTest(
      'Auth halaman $nama 1280x800',
      fileName: '${nama}_1280',
      builder: () => SizedBox.fromSize(size: lebar, child: bangun()),
    );
  }
}
