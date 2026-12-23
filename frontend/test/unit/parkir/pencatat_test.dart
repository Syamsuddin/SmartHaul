import 'package:flutter_test/flutter_test.dart';
import 'package:smarthaul/features/parkir/domain/pencatat.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

void main() {
  group('Parkir domain', () {
    test('langkah Bus/R4 +1, R2 +5', () {
      expect(langkahUntuk(JenisKendaraan.bus), 1);
      expect(langkahUntuk(JenisKendaraan.r4), 1);
      expect(langkahUntuk(JenisKendaraan.r2), r2Step);
      expect(r2Step, 5);
    });

    test('bolehUndo tepat di batas 5 detik, lewat sedikit → tidak', () {
      final ketuk = DateTime.utc(2027, 9, 1, 8);
      expect(bolehUndo(ketuk, ketuk), true);
      expect(
        bolehUndo(ketuk, ketuk.add(const Duration(seconds: 5))),
        true,
      );
      expect(
        bolehUndo(ketuk, ketuk.add(const Duration(milliseconds: 5001))),
        false,
      );
    });

    test('balikMutasi membalik arah, jenis/jumlah/stiker tetap, uuid baru', () {
      final asal = MutasiParkirInput(
        arah: MutasiParkirInputArahEnum.masuk,
        jenis: JenisKendaraan.r2,
        jumlah: 5,
        zonaStikerId: 'zs-merah',
        clientUuid: 'asal',
        waktu: DateTime.utc(2027, 9, 1, 8),
      );
      final balik = balikMutasi(
        asal,
        clientUuid: 'baru',
        waktu: DateTime.utc(2027, 9, 1, 8, 0, 3),
      );
      expect(balik.arah, MutasiParkirInputArahEnum.keluar);
      expect(balik.jenis, asal.jenis);
      expect(balik.jumlah, asal.jumlah);
      expect(balik.zonaStikerId, asal.zonaStikerId);
      expect(balik.clientUuid, 'baru');
      expect(balik.clientUuid, isNot(asal.clientUuid));
    });

    test('balikMutasi keluar → masuk', () {
      final asal = MutasiParkirInput(
        arah: MutasiParkirInputArahEnum.keluar,
        jenis: JenisKendaraan.bus,
        jumlah: 1,
        clientUuid: 'asal',
        waktu: DateTime.utc(2027, 9, 1, 8),
      );
      final balik = balikMutasi(
        asal,
        clientUuid: 'baru',
        waktu: DateTime.utc(2027, 9, 1, 8, 0, 2),
      );
      expect(balik.arah, MutasiParkirInputArahEnum.masuk);
      expect(balik.zonaStikerId, isNull);
    });
  });
}
