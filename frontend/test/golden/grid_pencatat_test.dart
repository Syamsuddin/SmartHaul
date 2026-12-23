import 'package:alchemist/alchemist.dart';
import 'package:flutter/material.dart';
import 'package:smarthaul/app/theme/theme.dart';
import 'package:smarthaul/core/auth/sesi_provider.dart';
import 'package:smarthaul/core/sync/status_sync.dart';
import 'package:smarthaul/core/sync/sync_provider.dart';
import 'package:smarthaul/core/ui/widgets/grid_pencatat.dart';
import 'package:smarthaul/features/parkir/data/repositori_parkir_provider.dart';
import 'package:smarthaul/features/parkir/presentation/pages/pencatat_page.dart';
import 'package:smarthaul/features/parkir/presentation/pencatat_provider.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

import '../bantuan/palsu.dart';

class PencatatTerpilih extends Pencatat {
  @override
  NegaraPencatat build() => NegaraPencatat(kantong: kantongContoh());
}

/// Golden GridPencatat (docs/26) + halaman pencatat dua breakpoint.
Future<void> main() async {
  const kompak = Size(360, 800);
  const lebar = Size(1280, 800);
  final pengguna = penggunaContoh(modul: [Modul.parkir]);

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

  await goldenTest(
    'Parkir GridPencatat masuk',
    fileName: 'grid_pencatat_masuk',
    pumpBeforeTest: (tester) => tester.pump(),
    builder: () => bingkai(
      tinggi: 300,
      GridPencatat(
        stiker: stikerContoh(),
        arah: MutasiParkirInputArahEnum.masuk,
        onKetuk: (_, _) {},
      ),
    ),
  );

  await goldenTest(
    'Parkir GridPencatat keluar',
    fileName: 'grid_pencatat_keluar',
    pumpBeforeTest: (tester) => tester.pump(),
    builder: () => bingkai(
      tinggi: 300,
      GridPencatat(
        stiker: stikerContoh(),
        arah: MutasiParkirInputArahEnum.keluar,
        onKetuk: (_, _) {},
      ),
    ),
  );

  final overrides = [
    sesiProvider.overrideWith(() => SesiPalsu(awal: pengguna)),
    syncWorkerProvider.overrideWith((ref) async => null),
    statusSyncProvider.overrideWith(
      (ref) => Stream.value(const StatusSync(jumlah: {'antre': 3})),
    ),
    kantongParkirProvider.overrideWith(
      (ref) => Stream.value([kantongContoh()]),
    ),
    zonaStikerProvider.overrideWith((ref) => Stream.value(stikerContoh())),
    haulAktifProvider.overrideWith((ref) => Stream.value(haulContoh())),
    tertundaPerKantongProvider.overrideWith(
      (ref) => Stream.value({'kp-1': 3}),
    ),
    pencatatProvider.overrideWith(PencatatTerpilih.new),
  ];

  Widget halaman() => bungkusRute(
        const PencatatPage(),
        lokasi: '/modul',
        overrides: overrides,
      );

  await goldenTest(
    'Parkir halaman pencatat 360x800',
    fileName: 'pencatat_360',
    builder: () => SizedBox.fromSize(size: kompak, child: halaman()),
  );
  await goldenTest(
    'Parkir halaman pencatat 1280x800',
    fileName: 'pencatat_1280',
    builder: () => SizedBox.fromSize(size: lebar, child: halaman()),
  );
}
