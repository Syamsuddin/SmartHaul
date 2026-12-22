import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smarthaul/core/auth/sesi_provider.dart';
import 'package:smarthaul/core/sync/status_sync.dart';
import 'package:smarthaul/core/sync/sync_provider.dart';
import 'package:smarthaul/core/ui/states/loading_state.dart';
import 'package:smarthaul/core/ui/widgets/dialog_konfirmasi.dart';
import 'package:smarthaul/features/beranda/presentation/pages/beranda_page.dart';

import '../../bantuan/palsu.dart';

void main() {
  group('Auth beranda', () {
    final pengguna = penggunaContoh();

    testWidgets('angka antre dan terkirim tampil', (tester) async {
      await tester.pumpWidget(
        bungkusRute(
          const BerandaPage(),
          overrides: [
            sesiProvider.overrideWith(() => SesiPalsu(awal: pengguna)),
            syncWorkerProvider.overrideWith((ref) async => null),
            statusSyncProvider.overrideWith(
              (ref) => Stream.value(
                const StatusSync(
                  jumlah: {'antre': 3, 'terkirim': 48, 'duplikat': 2},
                ),
              ),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Budi Santoso'), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
      expect(find.text('50'), findsOneWidget);
    });

    testWidgets('status loading → LoadingState', (tester) async {
      await tester.pumpWidget(
        bungkusRute(
          const BerandaPage(),
          overrides: [
            sesiProvider.overrideWith(() => SesiPalsu(awal: pengguna)),
            syncWorkerProvider.overrideWith((ref) async => null),
            statusSyncProvider.overrideWith(
              (ref) => const Stream<StatusSync>.empty(),
            ),
          ],
        ),
      );
      expect(find.byType(LoadingState), findsWidgets);
    });

    testWidgets('keluar dengan antrean: dialog menyebut jumlah, batal aman',
        (tester) async {
      final sesi = SesiPalsu(awal: pengguna);
      await tester.pumpWidget(
        bungkusRute(
          const BerandaPage(),
          overrides: [
            sesiProvider.overrideWith(() => sesi),
            syncWorkerProvider.overrideWith((ref) async => null),
            statusSyncProvider.overrideWith(
              (ref) => Stream.value(const StatusSync(jumlah: {'antre': 3})),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Keluar'));
      await tester.pumpAndSettle();
      expect(find.byType(DialogKonfirmasi), findsOneWidget);
      expect(find.text('3 catatan belum terkirim'), findsOneWidget);

      await tester.tap(find.text('Batalkan'));
      await tester.pumpAndSettle();
      expect(sesi.keluarDipanggil, isFalse);

      await tester.tap(find.text('Keluar'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Keluar'));
      await tester.pump();
      await tester.pump();
      expect(sesi.keluarDipanggil, isTrue);
    });
  });
}
