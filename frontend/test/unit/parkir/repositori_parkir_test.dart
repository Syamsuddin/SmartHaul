import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:smarthaul/core/db/antrean_dao.dart';
import 'package:smarthaul/core/db/database.dart';
import 'package:smarthaul/features/parkir/data/repositori_parkir.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

import '../../bantuan/palsu.dart';

void main() {
  group('Parkir repositori', () {
    late AppDatabase db;
    late RepositoriParkir repo;

    setUp(() {
      db = AppDatabase(AppDatabase.executorMemori());
      repo = RepositoriParkir(db);
    });

    tearDown(() async {
      await db.close();
    });

    test('catatMutasi melahirkan baris antre ber-uuid, payload & target benar',
        () async {
      final uuid = await repo.catatMutasi(
        kantongParkirId: 'kp-1',
        arah: MutasiParkirInputArahEnum.masuk,
        jenis: JenisKendaraan.r2,
        jumlah: 5,
        zonaStikerId: 'zs-merah',
        waktu: DateTime.utc(2027, 9, 1, 8),
      );
      final baris = await db.antreanDao.semua();
      expect(baris, hasLength(1));
      expect(baris.single.clientUuid, uuid);
      expect(baris.single.status, StatusAntre.antre.name);
      expect(
        baris.single.jenis,
        SyncPushRequestItemInnerJenisEnum.mutasiParkir.value,
      );
      expect(baris.single.targetId, 'kp-1');
      final payload = MutasiParkirInput.fromJson(
        jsonDecode(baris.single.payload) as Map<String, dynamic>,
      );
      expect(payload.arah, MutasiParkirInputArahEnum.masuk);
      expect(payload.jenis, JenisKendaraan.r2);
      expect(payload.jumlah, 5);
      expect(payload.zonaStikerId, 'zs-merah');
      expect(payload.clientUuid, uuid);
    });

    test('clientUuid diberikan dipakai apa adanya (idempoten)', () async {
      final uuid = await repo.catatMutasi(
        kantongParkirId: 'kp-1',
        arah: MutasiParkirInputArahEnum.masuk,
        jenis: JenisKendaraan.bus,
        jumlah: 1,
        clientUuid: 'uuid-tetap',
      );
      expect(uuid, 'uuid-tetap');
    });

    test('pantauTertundaPerKantong menjumlah net masuk−keluar per KP',
        () async {
      await repo.catatMutasi(
        kantongParkirId: 'kp-1',
        arah: MutasiParkirInputArahEnum.masuk,
        jenis: JenisKendaraan.r4,
        jumlah: 1,
      );
      await repo.catatMutasi(
        kantongParkirId: 'kp-1',
        arah: MutasiParkirInputArahEnum.masuk,
        jenis: JenisKendaraan.r2,
        jumlah: 5,
      );
      await repo.catatMutasi(
        kantongParkirId: 'kp-1',
        arah: MutasiParkirInputArahEnum.keluar,
        jenis: JenisKendaraan.bus,
        jumlah: 1,
      );
      await repo.catatMutasi(
        kantongParkirId: 'kp-2',
        arah: MutasiParkirInputArahEnum.keluar,
        jenis: JenisKendaraan.r4,
        jumlah: 1,
      );
      final delta = await repo.pantauTertundaPerKantong().first;
      expect(delta['kp-1'], 5); // +1 +5 −1
      expect(delta['kp-2'], -1);
    });

    test('hanya baris antre ber-target yang dihitung; terkirim/ditolak abai',
        () async {
      final u1 = await repo.catatMutasi(
        kantongParkirId: 'kp-1',
        arah: MutasiParkirInputArahEnum.masuk,
        jenis: JenisKendaraan.r4,
        jumlah: 1,
      );
      await repo.catatMutasi(
        kantongParkirId: 'kp-1',
        arah: MutasiParkirInputArahEnum.masuk,
        jenis: JenisKendaraan.r4,
        jumlah: 1,
      );
      await db.antreanDao.tandai(u1, StatusAntre.terkirim);
      final delta = await repo.pantauTertundaPerKantong().first;
      expect(delta['kp-1'], 1);
    });

    test('acuan ter-decode: kantong, stiker, haul', () async {
      await seedParkir(db);
      final kantong = await repo.pantauKantong().first;
      expect(kantong.single.kode, 'KP-01');
      expect(kantong.single.terisi.r2, 10);
      final stiker = await repo.pantauStiker().first;
      expect(stiker.map((s) => s.warna), contains(ZonaStikerWarnaEnum.merah));
      final haul = await repo.pantauHaul().first;
      expect(haul?.faseAktif, Fase.kedatangan);
    });

    test('pantauHaul null saat koleksi kosong', () async {
      expect(await repo.pantauHaul().first, isNull);
    });
  });
}
