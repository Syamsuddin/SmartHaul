import 'package:flutter_test/flutter_test.dart';
import 'package:smarthaul/core/db/acuan_dao.dart';
import 'package:smarthaul/core/db/antrean_dao.dart';
import 'package:smarthaul/core/db/database.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(AppDatabase.executorMemori());
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> antreSatu(String uuid, {DateTime? waktu}) {
    return db.antreanDao.antre(
      clientUuid: uuid,
      jenis: 'parkir',
      payloadJson: '{}',
      waktu: waktu ?? DateTime.utc(2027, 9, 1, 8),
    );
  }

  group('AntreanDao', () {
    test('baris lahir berstatus antre dengan percobaan 0', () async {
      await antreSatu('u1');
      final baris = await db.antreanDao.semua();
      expect(baris.single.status, 'antre');
      expect(baris.single.percobaan, 0);
      expect(baris.single.clientUuid, 'u1');
    });

    test('siapKirim menghormati backoff dan urutan waktu', () async {
      await antreSatu('u2', waktu: DateTime.utc(2027, 9, 1, 9));
      await antreSatu('u1', waktu: DateTime.utc(2027, 9, 1, 8));
      await db.antreanDao.jadwalkanUlang(
        'u1',
        DateTime.utc(2027, 9, 1, 10),
      );
      final kini = DateTime.utc(2027, 9, 1, 9, 30);
      final siap = await db.antreanDao.siapKirim(kini);
      expect(siap.map((b) => b.clientUuid), ['u2']);
      final nanti = await db.antreanDao.siapKirim(
        DateTime.utc(2027, 9, 1, 10),
      );
      expect(nanti.map((b) => b.clientUuid), ['u1', 'u2']);
      final u1 = (await db.antreanDao.semua())
          .firstWhere((b) => b.clientUuid == 'u1');
      expect(u1.percobaan, 1);
      expect(u1.status, 'antre', reason: 'galat sementara tidak menghapus');
    });

    test('siapKirim maksimum 500 baris per batch', () async {
      for (var i = 0; i < 501; i++) {
        await antreSatu('u$i');
      }
      final siap = await db.antreanDao.siapKirim(DateTime.utc(2027, 9, 2));
      expect(siap, hasLength(500));
    });

    test('tandai terkirim/duplikat membersihkan galat', () async {
      await antreSatu('u1');
      await db.antreanDao.tandaiDitolak('u1', 'validasi', 'wajib diisi');
      var baris = (await db.antreanDao.semua()).single;
      expect(baris.status, 'ditolak');
      expect(baris.kodeError, 'validasi');
      expect(baris.pesanError, 'wajib diisi');
      await db.antreanDao.tandai('u1', StatusAntre.terkirim);
      baris = (await db.antreanDao.semua()).single;
      expect(baris.status, 'terkirim');
      expect(baris.kodeError, isNull);
      expect(baris.pesanError, isNull);
    });

    test('hitungPerStatus mengelompokkan semua status', () async {
      await antreSatu('u1');
      await antreSatu('u2');
      await antreSatu('u3');
      await db.antreanDao.tandai('u2', StatusAntre.duplikat);
      await db.antreanDao.tandaiDitolak('u3', 'x', 'y');
      final hitung = await db.antreanDao.hitungPerStatus();
      expect(hitung, {'antre': 1, 'duplikat': 1, 'ditolak': 1});
    });
  });

  group('AcuanDao', () {
    test('gantiKoleksi mengganti seluruh isi', () async {
      await db.acuanDao.gantiKoleksi('posko', [
        const BarisAcuan(id: 'p1', payload: '{"nama":"A"}', updatedAt: 't1'),
      ]);
      await db.acuanDao.gantiKoleksi('posko', [
        const BarisAcuan(id: 'p2', payload: '{"nama":"B"}', updatedAt: 't2'),
      ]);
      final baris = await db.acuanDao.bacaKoleksi('posko');
      expect(baris.map((b) => b.id), ['p2']);
    });

    test('hapusEntri hanya untuk koleksi dikenal', () async {
      await db.acuanDao.gantiKoleksi('posko', [
        const BarisAcuan(id: 'p1', payload: '{}', updatedAt: 't1'),
      ]);
      await db.acuanDao.hapusEntri('posko', 'p1');
      expect(await db.acuanDao.bacaKoleksi('posko'), isEmpty);
      await db.acuanDao.hapusEntri('tabel_asing', 'p1');
    });

    test('koleksi tak dikenal ditolak', () async {
      expect(
        () => db.acuanDao.gantiKoleksi('asing', []),
        throwsArgumentError,
      );
    });

    test('hapusSemua mengosongkan semua koleksi', () async {
      await db.acuanDao.gantiKoleksi('posko', [
        const BarisAcuan(id: 'p1', payload: '{}', updatedAt: 't1'),
      ]);
      await db.acuanDao.gantiKoleksi('dapur', [
        const BarisAcuan(id: 'd1', payload: '{}', updatedAt: 't1'),
      ]);
      await db.acuanDao.hapusSemua();
      expect(await db.acuanDao.bacaKoleksi('posko'), isEmpty);
      expect(await db.acuanDao.bacaKoleksi('dapur'), isEmpty);
    });
  });

  group('MetaSyncDao', () {
    test('satu baris, perbarui parsial, kosongkan', () async {
      final awal = await db.metaSyncDao.baca();
      expect(awal.id, 1);
      expect(awal.terakhirPullAt, isNull);
      await db.metaSyncDao.perbarui(
        terakhirPullAt: '2027-09-01T08:00:00Z',
        haulId: 'h1',
        perangkatId: 'dev1',
      );
      await db.metaSyncDao.perbarui(haulId: 'h2');
      final meta = await db.metaSyncDao.baca();
      expect(meta.terakhirPullAt, '2027-09-01T08:00:00Z');
      expect(meta.haulId, 'h2');
      expect(meta.perangkatId, 'dev1');
      await db.metaSyncDao.kosongkan();
      final kosong = await db.metaSyncDao.baca();
      expect(kosong.terakhirPullAt, isNull);
      expect(kosong.haulId, isNull);
      expect(kosong.perangkatId, 'dev1');
    });
  });
}
