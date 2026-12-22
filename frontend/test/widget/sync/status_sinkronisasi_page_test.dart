import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smarthaul/core/auth/sesi_provider.dart';
import 'package:smarthaul/core/sync/status_sync.dart';
import 'package:smarthaul/core/sync/sync_provider.dart';
import 'package:smarthaul/core/ui/states/empty_state.dart';
import 'package:smarthaul/core/ui/states/error_state.dart';
import 'package:smarthaul/core/ui/states/loading_state.dart';
import 'package:smarthaul/features/sync/data/repositori_status_sync_provider.dart';
import 'package:smarthaul/features/sync/domain/item_antrean.dart';
import 'package:smarthaul/features/sync/presentation/pages/status_sinkronisasi_page.dart';

import '../../bantuan/palsu.dart';

void main() {
  group('Sync status sinkronisasi', () {
    final pengguna = penggunaContoh();

    List<Override> overridesDasar({Stream<StatusSync>? status}) => [
          sesiProvider.overrideWith(() => SesiPalsu(awal: pengguna)),
          syncWorkerProvider.overrideWith((ref) async => null),
          statusSyncProvider.overrideWith(
            (ref) => status ?? Stream.value(const StatusSync()),
          ),
        ];

    testWidgets('loading saat repositori belum siap', (tester) async {
      await tester.pumpWidget(
        bungkusRute(
          const StatusSinkronisasiPage(),
          lokasi: '/status-sinkronisasi',
          overrides: [
            ...overridesDasar(),
            repositoriStatusSyncProvider.overrideWith(
              (ref) => Completer<RepositoriPalsu>().future,
            ),
          ],
        ),
      );
      expect(find.byType(LoadingState), findsWidgets);
    });

    testWidgets('galat membuka antrean → Coba lagi', (tester) async {
      await tester.pumpWidget(
        bungkusRute(
          const StatusSinkronisasiPage(),
          lokasi: '/status-sinkronisasi',
          overrides: [
            ...overridesDasar(),
            repositoriStatusSyncProvider.overrideWith(
              (ref) async => throw StateError('db rusak'),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(ErrorState), findsOneWidget);
      expect(find.text('Gagal membuka antrean lokal.'), findsOneWidget);
      expect(find.text('Coba lagi'), findsOneWidget);
    });

    testWidgets('kosong → Tidak ada antrean', (tester) async {
      await tester.pumpWidget(
        bungkusRute(
          const StatusSinkronisasiPage(),
          lokasi: '/status-sinkronisasi',
          overrides: [
            ...overridesDasar(),
            repositoriStatusSyncProvider.overrideWith(
              (ref) async => RepositoriPalsu([]),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(EmptyState), findsOneWidget);
      expect(find.text('Tidak ada antrean'), findsOneWidget);
    });

    testWidgets('ditolak tampil dengan pesan kontrak dan percobaan',
        (tester) async {
      final items = [
        ItemAntrean(
          clientUuid: 'a',
          jenis: 'mutasi_parkir',
          waktu: DateTime.utc(2027, 12, 12, 2, 15),
          status: 'antre',
          percobaan: 2,
        ),
        ItemAntrean(
          clientUuid: 'b',
          jenis: 'laporan',
          waktu: DateTime.utc(2027, 12, 12, 2, 16),
          status: 'ditolak',
          kodeError: 'validasi',
          pesanError: 'Periksa kembali isian yang ditandai.',
        ),
      ];
      await tester.pumpWidget(
        bungkusRute(
          const StatusSinkronisasiPage(),
          lokasi: '/status-sinkronisasi',
          overrides: [
            ...overridesDasar(),
            repositoriStatusSyncProvider.overrideWith(
              (ref) async => RepositoriPalsu(items),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('antre'), findsOneWidget);
      expect(find.text('ditolak'), findsOneWidget);
      expect(
        find.text('Periksa kembali isian yang ditandai.'),
        findsOneWidget,
      );
      expect(find.text('Percobaan ke-2'), findsOneWidget);
      expect(find.text('12 Des 2027, 10.15 WITA'), findsOneWidget);
    });

    testWidgets('Kirim sekarang terkunci saat sedang kirim', (tester) async {
      final worker = MockSyncWorker();
      when(worker.kirimSekarang).thenAnswer((_) async {});
      await tester.pumpWidget(
        bungkusRute(
          const StatusSinkronisasiPage(),
          lokasi: '/status-sinkronisasi',
          overrides: [
            sesiProvider.overrideWith(() => SesiPalsu(awal: pengguna)),
            syncWorkerProvider.overrideWith((ref) async => worker),
            statusSyncProvider.overrideWith(
              (ref) => Stream.value(const StatusSync(sedangKirim: true)),
            ),
            repositoriStatusSyncProvider.overrideWith(
              (ref) async => RepositoriPalsu([]),
            ),
          ],
        ),
      );
      await tester.pump();
      await tester.pump();
      await tester.pump();
      final tombol = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, 'Kirim sekarang'),
      );
      expect(tombol.onPressed, isNull);
      verifyNever(worker.kirimSekarang);
    });
  });
}
