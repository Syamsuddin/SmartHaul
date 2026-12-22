import 'package:alchemist/alchemist.dart';
import 'package:flutter/material.dart';
import 'package:smarthaul/core/auth/sesi_provider.dart';
import 'package:smarthaul/core/sync/status_sync.dart';
import 'package:smarthaul/core/sync/sync_provider.dart';
import 'package:smarthaul/core/ui/widgets/kerangka_adaptif.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

import '../bantuan/palsu.dart';

/// Golden menu per peran (docs/23 P2): 360×800 dan 1280×800.
Future<void> main() async {
  const kompak = Size(360, 800);
  const lebar = Size(1280, 800);

  final peran = <String, Pengguna>{
    'admin': penggunaContoh(peran: Peran.admin),
    'koordinator': penggunaContoh(
      peran: Peran.koordinator,
      organisasiId: 'o-1',
    ),
    'petugas': penggunaContoh(modul: [Modul.parkir, Modul.logistik]),
    'relawan': penggunaContoh(peran: Peran.relawan),
  };

  Widget kerangka(Pengguna p) => bungkusRute(
        KerangkaAdaptif(
          pengguna: p,
          judul: 'SmartHaul',
          body: const Center(child: Text('Isi modul')),
        ),
        overrides: [
          sesiProvider.overrideWith(() => SesiPalsu(awal: p)),
          syncWorkerProvider.overrideWith((ref) async => null),
          statusSyncProvider.overrideWith(
            (ref) => Stream.value(const StatusSync(jumlah: {'antre': 2})),
          ),
        ],
      );

  for (final entri in peran.entries) {
    await goldenTest(
      'Auth menu ${entri.key} 360x800',
      fileName: 'menu_${entri.key}_360',
      builder: () => SizedBox.fromSize(
        size: kompak,
        child: kerangka(entri.value),
      ),
    );
    await goldenTest(
      'Auth menu ${entri.key} 1280x800',
      fileName: 'menu_${entri.key}_1280',
      builder: () => SizedBox.fromSize(
        size: lebar,
        child: kerangka(entri.value),
      ),
    );
  }
}
