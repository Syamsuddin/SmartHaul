import 'package:alchemist/alchemist.dart';
import 'package:flutter/material.dart';
import 'package:smarthaul/app/theme/theme.dart';
import 'package:smarthaul/core/sync/status_sync.dart';
import 'package:smarthaul/core/ui/states/empty_state.dart';
import 'package:smarthaul/core/ui/states/error_state.dart';
import 'package:smarthaul/core/ui/states/loading_state.dart';
import 'package:smarthaul/core/ui/widgets/badge_status.dart';
import 'package:smarthaul/core/ui/widgets/banner_sinkron.dart';
import 'package:smarthaul/core/ui/widgets/field_formulir.dart';
import 'package:smarthaul/core/ui/widgets/kartu_angka.dart';

/// Golden komponen inti (docs/13), lebar kompak 360.
Future<void> main() async {
  await goldenTest(
    'Auth komponen inti',
    fileName: 'komponen_inti',
    pumpBeforeTest: (tester) => tester.pump(),
    builder: () => GoldenTestGroup(
      columns: 2,
      scenarioConstraints: const BoxConstraints(maxWidth: 360),
      children: [
        GoldenTestScenario(
          name: 'BadgeStatus',
          child: bingkai(
            tinggi: 120,
            const Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                BadgeStatus.baik(label: 'lancar'),
                BadgeStatus.perhatian(label: 'antre'),
                BadgeStatus.bahaya(label: 'ditolak'),
                BadgeStatus.nonaktif(label: 'nonaktif'),
              ],
            ),
          ),
        ),
        GoldenTestScenario(
          name: 'KartuAngka tertunda',
          child: bingkai(
            tinggi: 200,
            const KartuAngka(label: 'Belum terkirim', nilai: 50, tertunda: 3),
          ),
        ),
        GoldenTestScenario(
          name: 'BannerSinkron',
          child: bingkai(
            tinggi: 120,
            BannerSinkron(
              status: const StatusSync(
                jumlah: {'antre': 4, 'ditolak': 1},
              ),
              onKirimSekarang: () {},
            ),
          ),
        ),
        GoldenTestScenario(
          name: 'EmptyState',
          child: bingkai(
            EmptyState(
              ikon: Icons.inbox,
              judul: 'Belum ada data',
              pesan: 'Data muncul setelah sinkron.',
              aksiLabel: 'Kembali',
              onAksi: () {},
            ),
          ),
        ),
        GoldenTestScenario(
          name: 'ErrorState',
          child: bingkai(
            ErrorState(
              pesan: 'Gagal membuka data lokal.',
              onCobaLagi: () {},
            ),
          ),
        ),
        GoldenTestScenario(
          name: 'LoadingState',
          child: bingkai(const LoadingState()),
        ),
        GoldenTestScenario(
          name: 'FieldFormulir',
          child: bingkai(
            tinggi: 120,
            FieldFormulir(
              label: 'Username atau email',
              controller: TextEditingController(),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget bingkai(Widget anak, {double tinggi = 320}) => MaterialApp(
      theme: tema(Brightness.light),
      debugShowCheckedModeBanner: false,
      home: SizedBox(
        width: 360,
        height: tinggi,
        child: Scaffold(
          body: Padding(padding: const EdgeInsets.all(16), child: anak),
        ),
      ),
    );
