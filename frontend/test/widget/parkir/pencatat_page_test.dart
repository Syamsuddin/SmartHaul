import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smarthaul/core/auth/sesi_provider.dart';
import 'package:smarthaul/core/db/database.dart';
import 'package:smarthaul/core/sync/status_sync.dart';
import 'package:smarthaul/core/sync/sync_provider.dart';
import 'package:smarthaul/core/ui/states/empty_state.dart';
import 'package:smarthaul/core/ui/states/error_state.dart';
import 'package:smarthaul/core/ui/states/loading_state.dart';
import 'package:smarthaul/features/parkir/data/repositori_parkir.dart';
import 'package:smarthaul/features/parkir/data/repositori_parkir_provider.dart';
import 'package:smarthaul/features/parkir/presentation/pages/pencatat_page.dart';
import 'package:smarthaul/features/parkir/presentation/pencatat_provider.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

import '../../bantuan/palsu.dart';

/// KP terpilih sejak awal supaya grid langsung tampil tanpa membuka dropdown.
class PencatatTerpilih extends Pencatat {
  @override
  NegaraPencatat build() => NegaraPencatat(kantong: kantongContoh());
}

void main() {
  group('Parkir pencatat', () {
    final pengguna = penggunaContoh(modul: [Modul.parkir]);
    late AppDatabase db;
    late RepositoriParkir repo;

    setUp(() {
      db = AppDatabase(AppDatabase.executorMemori());
      repo = RepositoriParkir(db);
      // HapticFeedback.lightImpact menunggu kanal platform; tanpa mock ini
      // ketuk() tidak pernah selesai di lingkungan tes.
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async => null,
      );
    });

    tearDown(() async {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, null);
      await db.close();
    });

    // pumpAndSettle tidak dipakai: SnackBar 5 detik akan ikut dibuang,
    // padahal tombol Undo harus tetap terlihat. Pump terbatas cukup untuk
    // menyelesaikan ketuk async (tulis db + haptik) dan memunculkan snackbar.
    Future<void> maju(WidgetTester tester, {int kali = 8}) async {
      for (var i = 0; i < kali; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    // Bongkar pohon di dalam badan tes lalu pump: stream drift menjadwalkan
    // Timer(0) saat dibatalkan; tanpa ini binding protes "Timer still pending".
    Future<void> bersih(WidgetTester tester) async {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 100));
    }

    List<Override> dasar({bool terpilih = true, bool pakaiRepo = true}) => [
          sesiProvider.overrideWith(() => SesiPalsu(awal: pengguna)),
          syncWorkerProvider.overrideWith((ref) async => null),
          statusSyncProvider.overrideWith(
            (ref) => Stream.value(const StatusSync()),
          ),
          if (pakaiRepo)
            repositoriParkirProvider.overrideWith((ref) async => repo),
          if (terpilih) pencatatProvider.overrideWith(PencatatTerpilih.new),
        ];

    Future<void> buka(WidgetTester tester, List<Override> overrides) async {
      tester.view.physicalSize = const Size(1280, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        bungkusRute(
          const PencatatPage(),
          lokasi: '/modul',
          overrides: overrides,
        ),
      );
      await maju(tester);
    }

    testWidgets('loading saat repositori belum siap', (tester) async {
      tester.view.physicalSize = const Size(1280, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        bungkusRute(
          const PencatatPage(),
          lokasi: '/modul',
          overrides: [
            sesiProvider.overrideWith(() => SesiPalsu(awal: pengguna)),
            syncWorkerProvider.overrideWith((ref) async => null),
            statusSyncProvider.overrideWith(
              (ref) => Stream.value(const StatusSync()),
            ),
            repositoriParkirProvider.overrideWith(
              (ref) => Completer<RepositoriParkir>().future,
            ),
          ],
        ),
      );
      await tester.pump();
      expect(find.byType(LoadingState), findsWidgets);
      await bersih(tester);
    });

    testWidgets('galat membuka data lokal → Coba lagi', (tester) async {
      await buka(tester, [
        ...dasar(pakaiRepo: false),
        repositoriParkirProvider.overrideWith(
          (ref) async => throw StateError('db rusak'),
        ),
      ]);
      expect(find.byType(ErrorState), findsOneWidget);
      expect(find.text('Gagal membuka data lokal.'), findsOneWidget);
      await bersih(tester);
    });

    testWidgets('kosong → Belum ada kantong parkir', (tester) async {
      await seedParkir(db, kantong: []);
      await buka(tester, dasar(terpilih: false));
      expect(find.byType(EmptyState), findsOneWidget);
      expect(find.text('Belum ada kantong parkir'), findsOneWidget);
      await bersih(tester);
    });

    testWidgets('fase belum ditetapkan → peringatan & grid nonaktif',
        (tester) async {
      await seedParkir(db, haul: haulContoh(fase: null));
      await buka(tester, dasar());
      expect(
        find.textContaining('Fase haul belum ditetapkan'),
        findsOneWidget,
      );
      final tombol = tester.widgetList<FilledButton>(find.byType(FilledButton));
      expect(tombol, isNotEmpty);
      expect(tombol.every((t) => t.onPressed == null), true);
      await bersih(tester);
    });

    testWidgets('server 50 + tertunda 3 → dua elemen terpisah', (tester) async {
      await seedParkir(db);
      for (var i = 0; i < 3; i++) {
        await repo.catatMutasi(
          kantongParkirId: 'kp-1',
          arah: MutasiParkirInputArahEnum.masuk,
          jenis: JenisKendaraan.r4,
          jumlah: 1,
        );
      }
      await buka(tester, dasar());
      expect(find.text('50'), findsOneWidget);
      expect(find.text('+3 belum terkirim'), findsOneWidget);
      await bersih(tester);
    });

    testWidgets('ketuk R4 ×3 → +3; R2 sekali → +5', (tester) async {
      await seedParkir(db);
      await buka(tester, dasar());
      final handle = tester.ensureSemantics();
      for (var i = 0; i < 3; i++) {
        await tester.tap(find.bySemanticsLabel('Tambah 1 R4 stiker Merah'));
        await maju(tester);
      }
      expect(find.text('+3 belum terkirim'), findsOneWidget);
      await tester.tap(find.bySemanticsLabel('Tambah 5 R2 stiker Merah'));
      await maju(tester);
      expect(find.text('+8 belum terkirim'), findsOneWidget);
      handle.dispose();
      await bersih(tester);
    });

    testWidgets('undo ≤5 detik = kejadian balik, bukan hapus', (tester) async {
      await seedParkir(db);
      await buka(tester, dasar());
      final handle = tester.ensureSemantics();
      await tester.tap(find.bySemanticsLabel('Tambah 1 R4 stiker Merah'));
      await maju(tester);
      expect(find.text('Undo'), findsOneWidget);
      await tester.tap(find.text('Undo'));
      await maju(tester);
      expect(find.text('Kejadian balik tercatat.'), findsOneWidget);
      final baris = await db.antreanDao.semua();
      expect(baris, hasLength(2));
      final arah = baris
          .map(
            (b) => MutasiParkirInput.fromJson(
              jsonDecode(b.payload) as Map<String, dynamic>,
            ).arah,
          )
          .toSet();
      expect(arah, {
        MutasiParkirInputArahEnum.masuk,
        MutasiParkirInputArahEnum.keluar,
      });
      expect(baris.map((b) => b.clientUuid).toSet(), hasLength(2));
      handle.dispose();
      await bersih(tester);
    });

    testWidgets('mode keluar → delta negatif tampil', (tester) async {
      await seedParkir(db);
      await buka(tester, dasar());
      await tester.tap(find.text('Keluar'));
      await maju(tester);
      final handle = tester.ensureSemantics();
      await tester.tap(find.bySemanticsLabel('Kurangi 1 R4 stiker Merah'));
      await maju(tester);
      expect(find.text('-1 belum terkirim'), findsOneWidget);
      handle.dispose();
      await bersih(tester);
    });

    testWidgets('pilih KP lewat dropdown memunculkan grid', (tester) async {
      await seedParkir(db);
      await buka(tester, dasar(terpilih: false));
      expect(
        find.text('Pilih kantong parkir untuk mulai mencatat.'),
        findsOneWidget,
      );
      await tester.tap(find.byType(TextField));
      await maju(tester);
      // Entri menu DropdownMenu diberi GlobalKey; anchor-nya tidak.
      await tester.tap(
        find
            .byWidgetPredicate((w) => w is MenuItemButton && w.key != null)
            .last,
        warnIfMissed: false,
      );
      await maju(tester);
      expect(find.text('Terisi KP-01'), findsOneWidget);
      expect(find.byType(FilledButton), findsNWidgets(9));
      await bersih(tester);
    });
  });
}
