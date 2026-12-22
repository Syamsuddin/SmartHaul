import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

import 'registry_kontrak.dart';

/// docs/13 Kontrak: model codegen mendekode contoh Prism untuk 97
/// operasi, plus tiap nilai enum `jenis` sync (celah G-03/G-04).
void main() {
  group('Kontrak', () {
    test('97 operasi tercakup', () {
      expect(dekoderKontrak.length + tanpaIsi.length, 97);
    });

    for (final entri in dekoderKontrak.entries) {
      test('${entri.key} mendekode contoh Prism', () {
        final body = File(
          'test/unit/kontrak/fixtures/${entri.key}.json',
        ).readAsStringSync();
        expect(entri.value(body), isNotNull);
      });
    }

    test('semua nilai enum jenis sync mendekode dua arah', () {
      const diKontrak = [
        'mutasi_parkir',
        'mutasi_logistik',
        'produksi_dapur',
        'kunjungan',
        'kondisi_jalur',
        'kondisi_fasilitas',
        'laporan',
        'checkin',
      ];
      expect(
        SyncPushRequestItemInnerJenisEnum.values.map((e) => e.value),
        unorderedEquals(diKontrak),
      );
      for (final jenis in diKontrak) {
        final item = SyncPushRequestItemInner.fromJson({
          'client_uuid': '11111111-2222-4333-8444-555555555555',
          'jenis': jenis,
          'payload': <String, dynamic>{'jumlah': 1},
          'waktu': '2027-12-12T02:15:00Z',
        });
        expect(item.jenis.value, jenis);
        final ulang = jsonDecode(jsonEncode(item)) as Map<String, dynamic>;
        expect(ulang['jenis'], jenis);
      }
    });
  });
}
