import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smarthaul/app/theme/theme.dart';
import 'package:smarthaul/core/errors/error_text.dart';
import 'package:smarthaul/core/ui/states/empty_state.dart';
import 'package:smarthaul/core/ui/states/error_state.dart';
import 'package:smarthaul/core/ui/states/loading_state.dart';
import 'package:smarthaul/core/ui/widgets/badge_status.dart';
import 'package:smarthaul/core/ui/widgets/kartu_angka.dart';

void main() {
  Widget bingkai(Widget anak) => MaterialApp(
        theme: tema(Brightness.light),
        debugShowCheckedModeBanner: false,
        home: Scaffold(body: anak),
      );

  group('Komponen state', () {
    testWidgets('EmptyState menjalankan aksi', (tester) async {
      var ditekan = false;
      await tester.pumpWidget(
        bingkai(
          EmptyState(
            ikon: Icons.inbox,
            judul: 'Belum ada data',
            pesan: 'Data muncul setelah sinkron.',
            aksiLabel: 'Kembali',
            onAksi: () => ditekan = true,
          ),
        ),
      );
      expect(find.text('Belum ada data'), findsOneWidget);
      await tester.tap(find.text('Kembali'));
      expect(ditekan, isTrue);
    });

    testWidgets('LoadingState menampilkan pesan', (tester) async {
      await tester.pumpWidget(bingkai(const LoadingState()));
      expect(find.text('Memuat…'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('ErrorState menjalankan Coba lagi', (tester) async {
      var ditekan = false;
      await tester.pumpWidget(
        bingkai(
          ErrorState(
            pesan: 'Gagal membuka data lokal.',
            onCobaLagi: () => ditekan = true,
          ),
        ),
      );
      await tester.tap(find.text('Coba lagi'));
      expect(ditekan, isTrue);
    });

    testWidgets('ErrorState.butuhSinyal memakai teks baku', (tester) async {
      await tester.pumpWidget(bingkai(const ErrorState.butuhSinyal()));
      expect(find.text(ErrorText.jaringan), findsOneWidget);
    });

    testWidgets('KartuAngka menampilkan angka tertunda', (tester) async {
      await tester.pumpWidget(
        bingkai(
          const KartuAngka(
            label: 'Belum terkirim',
            nilai: 50,
            tertunda: 3,
          ),
        ),
      );
      expect(find.text('50'), findsOneWidget);
      expect(find.text('+3 belum terkirim'), findsOneWidget);
    });

    testWidgets('BadgeStatus empat varian', (tester) async {
      await tester.pumpWidget(
        bingkai(
          const Row(
            children: [
              BadgeStatus.baik(label: 'lancar'),
              BadgeStatus.perhatian(label: 'antre'),
              BadgeStatus.bahaya(label: 'ditolak'),
              BadgeStatus.nonaktif(label: 'nonaktif'),
            ],
          ),
        ),
      );
      for (final label in ['lancar', 'antre', 'ditolak', 'nonaktif']) {
        expect(find.text(label), findsOneWidget);
      }
    });
  });
}
