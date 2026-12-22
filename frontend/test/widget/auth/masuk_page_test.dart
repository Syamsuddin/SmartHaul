import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smarthaul/core/auth/sesi_provider.dart';
import 'package:smarthaul/core/errors/error_text.dart';
import 'package:smarthaul/core/errors/galat_api.dart';
import 'package:smarthaul/core/sync/sync_provider.dart';
import 'package:smarthaul/features/auth/presentation/pages/masuk_page.dart';

import '../../bantuan/palsu.dart';

void main() {
  group('Auth masuk', () {
    Future<void> isiDanKirim(WidgetTester tester) async {
      await tester.enterText(find.byType(TextFormField).at(0), 'budi');
      await tester.enterText(find.byType(TextFormField).at(1), 'rahasia');
      await tester.tap(find.text('Masuk'));
      await tester.pump();
    }

    testWidgets('web menampilkan captcha, HP tidak', (tester) async {
      Widget captchaPalsu(void Function(String) onToken) => TextButton(
            onPressed: () => onToken('token-uji'),
            child: const Text('CAPTCHA-UJI'),
          );
      await tester.pumpWidget(
        bungkusRute(
          MasukPage(webOverride: true, captchaBuilder: captchaPalsu),
          lokasi: '/masuk',
          overrides: [sesiProvider.overrideWith(SesiPalsu.new)],
        ),
      );
      expect(find.text('CAPTCHA-UJI'), findsOneWidget);

      await tester.pumpWidget(
        bungkusRute(
          const MasukPage(webOverride: false),
          lokasi: '/masuk',
          overrides: [sesiProvider.overrideWith(SesiPalsu.new)],
        ),
      );
      expect(find.text('CAPTCHA-UJI'), findsNothing);
    });

    testWidgets('web tanpa token captcha menolak kirim', (tester) async {
      final sesi = SesiPalsu();
      await tester.pumpWidget(
        bungkusRute(
          MasukPage(
            webOverride: true,
            captchaBuilder: (_) => const SizedBox(height: 78),
          ),
          lokasi: '/masuk',
          overrides: [sesiProvider.overrideWith(() => sesi)],
        ),
      );
      await isiDanKirim(tester);
      expect(find.text('Selesaikan captcha terlebih dahulu.'), findsOneWidget);
      expect(sesi.jumlahMasuk, 0);
    });

    testWidgets('field kosong memunculkan validasi', (tester) async {
      await tester.pumpWidget(
        bungkusRute(
          const MasukPage(webOverride: false),
          lokasi: '/masuk',
          overrides: [sesiProvider.overrideWith(SesiPalsu.new)],
        ),
      );
      await tester.tap(find.text('Masuk'));
      await tester.pump();
      expect(find.text('Wajib diisi.'), findsNWidgets(2));
    });

    testWidgets('429 memulai hitung mundur dari coba_lagi_detik',
        (tester) async {
      final sesi = SesiPalsu(
        galatMasuk: const GalatApi(
          code: 'terlalu_sering',
          message: 'Terlalu sering. Tunggu hitung mundur selesai.',
          statusCode: 429,
          details: {'coba_lagi_detik': 30},
        ),
      );
      await tester.pumpWidget(
        bungkusRute(
          const MasukPage(webOverride: false),
          lokasi: '/masuk',
          overrides: [sesiProvider.overrideWith(() => sesi)],
        ),
      );
      await isiDanKirim(tester);
      await tester.pump();
      expect(find.text('Coba lagi dalam 30 detik'), findsOneWidget);
      expect(
        tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
        isNull,
      );
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('Coba lagi dalam 29 detik'), findsOneWidget);
      await tester.pump(const Duration(seconds: 29));
      expect(find.textContaining('Coba lagi dalam'), findsNothing);
    });

    testWidgets('tidak_sah menampilkan pesan kontrak', (tester) async {
      final sesi = SesiPalsu(
        galatMasuk: const GalatApi(
          code: 'tidak_sah',
          message: 'Username atau kata sandi salah.',
          statusCode: 401,
        ),
      );
      await tester.pumpWidget(
        bungkusRute(
          const MasukPage(webOverride: false),
          lokasi: '/masuk',
          overrides: [sesiProvider.overrideWith(() => sesi)],
        ),
      );
      await isiDanKirim(tester);
      await tester.pump();
      expect(find.text('Username atau kata sandi salah.'), findsOneWidget);
    });

    testWidgets('HP: pull penuh dengan progres lalu ke beranda',
        (tester) async {
      final worker = MockSyncWorker();
      final gerbang = Completer<void>();
      when(
        () => worker.pullAwal(progres: any(named: 'progres')),
      ).thenAnswer((inv) async {
        final progres =
            inv.namedArguments[#progres] as void Function(int, int)?;
        progres?.call(7, 13);
        await gerbang.future;
      });
      final sesi = SesiPalsu(hasilMasuk: penggunaContoh());
      await tester.pumpWidget(
        bungkusRute(
          const MasukPage(webOverride: false),
          lokasi: '/masuk',
          overrides: [
            sesiProvider.overrideWith(() => sesi),
            syncWorkerProvider.overrideWith((ref) async => worker),
          ],
        ),
      );
      await isiDanKirim(tester);
      await tester.pump();
      await tester.pump();
      expect(find.text('Mengambil data'), findsOneWidget);
      expect(find.text('7 dari 13 koleksi'), findsOneWidget);
      gerbang.complete();
      await tester.pump();
      await tester.pump();
      expect(find.text('BERANDA'), findsOneWidget);
    });

    testWidgets('pull gagal → pesan data belum lengkap, tetap masuk',
        (tester) async {
      final worker = MockSyncWorker();
      when(
        () => worker.pullAwal(progres: any(named: 'progres')),
      ).thenThrow(const GalatApi(code: 'jaringan', message: 'offline'));
      final sesi = SesiPalsu(hasilMasuk: penggunaContoh());
      await tester.pumpWidget(
        bungkusRute(
          const MasukPage(webOverride: false),
          lokasi: '/masuk',
          overrides: [
            sesiProvider.overrideWith(() => sesi),
            syncWorkerProvider.overrideWith((ref) async => worker),
          ],
        ),
      );
      await isiDanKirim(tester);
      for (var i = 0; i < 4; i++) {
        await tester.pump();
      }
      expect(find.text(ErrorText.dataBelumLengkap), findsOneWidget);
      expect(find.text('BERANDA'), findsOneWidget);
    });
  });
}
