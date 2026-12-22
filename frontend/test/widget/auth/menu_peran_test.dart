import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smarthaul/core/auth/sesi_provider.dart';
import 'package:smarthaul/core/sync/status_sync.dart';
import 'package:smarthaul/core/sync/sync_provider.dart';
import 'package:smarthaul/core/ui/widgets/kerangka_adaptif.dart';
import 'package:smarthaul/features/auth/domain/menu_peran.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

import '../../bantuan/palsu.dart';

List<String> semuaLabel(List<ItemMenu> menu) => [
      for (final m in menu) ...[m.label, ...semuaLabel(m.anak)],
    ];

void main() {
  group('Auth menu peran', () {
    test('admin: 15 grup sesuai docs/05', () {
      final menu = menuUntuk(penggunaContoh(peran: Peran.admin), web: false);
      expect(menu.map((m) => m.label), [
        'Dasbor komando',
        'Struktur lapangan',
        'Relawan',
        'Logistik',
        'Parkir',
        'Dapur',
        'Lalu lintas',
        'Laporan',
        'Kesehatan',
        'Penginapan',
        'Kebersihan',
        'Pengumuman',
        'Rekap & laporan',
        'Analitik AI',
        'Pengaturan',
      ]);
      expect(
        semuaLabel(menu),
        containsAll(['Pencatat gerbang', 'Zona & stiker', 'Kotak masuk WA']),
      );
    });

    test('web menyembunyikan Pencatat gerbang', () {
      for (final peran in [Peran.admin, Peran.petugas]) {
        final menu = menuUntuk(
          penggunaContoh(peran: peran, modul: [Modul.parkir]),
          web: true,
        );
        expect(semuaLabel(menu), isNot(contains('Pencatat gerbang')));
      }
    });

    test('koordinator: label mengikuti lingkup', () {
      final zona = menuUntuk(
        penggunaContoh(peran: Peran.koordinator),
        web: false,
      );
      expect(zona.first.label, 'Dasbor zona');
      expect(semuaLabel(zona), contains('Logistik zona'));
      final organisasi = menuUntuk(
        penggunaContoh(peran: Peran.koordinator, organisasiId: 'o-1'),
        web: false,
      );
      expect(organisasi.first.label, 'Dasbor organisasi');
      expect(semuaLabel(organisasi), contains('Dapur organisasi'));
    });

    test('petugas: modulnya + Buat laporan + Status sinkronisasi', () {
      final menu = menuUntuk(
        penggunaContoh(modul: [Modul.parkir, Modul.logistik]),
        web: false,
      );
      expect(menu.map((m) => m.label), [
        'Parkir',
        'Logistik',
        'Buat laporan',
        'Status sinkronisasi',
      ]);
    });

    test('relawan: tepat lima tujuan', () {
      final menu = menuUntuk(penggunaContoh(peran: Peran.relawan), web: false);
      expect(menu.map((m) => m.label), [
        'Tugas saya',
        'Check-in QR',
        'Buat laporan',
        'Pengumuman',
        'Status sinkronisasi',
      ]);
    });

    testWidgets('petugas multi-modul: bottom bar ≤ 3 lewat tab Modul',
        (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final pengguna = penggunaContoh(modul: [Modul.parkir, Modul.logistik]);
      await tester.pumpWidget(
        bungkusRute(
          KerangkaAdaptif(
            pengguna: pengguna,
            judul: 'SmartHaul',
            body: const SizedBox.shrink(),
          ),
          overrides: [
            sesiProvider.overrideWith(() => SesiPalsu(awal: pengguna)),
            syncWorkerProvider.overrideWith((ref) async => null),
            statusSyncProvider.overrideWith(
              (ref) => Stream.value(const StatusSync()),
            ),
          ],
        ),
      );
      final bar = tester.widget<NavigationBar>(find.byType(NavigationBar));
      expect(bar.destinations.length, 3);
      expect(
        bar.destinations.cast<NavigationDestination>().map((d) => d.label),
        ['Modul', 'Buat laporan', 'Status sinkronisasi'],
      );
    });

    testWidgets('relawan: bottom bar tepat lima', (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final pengguna = penggunaContoh(peran: Peran.relawan);
      await tester.pumpWidget(
        bungkusRute(
          KerangkaAdaptif(
            pengguna: pengguna,
            judul: 'SmartHaul',
            body: const SizedBox.shrink(),
          ),
          overrides: [
            sesiProvider.overrideWith(() => SesiPalsu(awal: pengguna)),
            syncWorkerProvider.overrideWith((ref) async => null),
            statusSyncProvider.overrideWith(
              (ref) => Stream.value(const StatusSync()),
            ),
          ],
        ),
      );
      final bar = tester.widget<NavigationBar>(find.byType(NavigationBar));
      expect(bar.destinations.length, 5);
    });
  });
}
