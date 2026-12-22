import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smarthaul/core/db/database.dart';

void main() {
  const kunci =
      'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa'
      'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa';
  const kunciSalah =
      'bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb'
      'bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb';
  late Directory dir;
  late File berkas;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('smarthaul_db_uji');
    berkas = File('${dir.path}/smarthaul.sqlite');
  });

  tearDown(() async {
    await dir.delete(recursive: true);
  });

  Future<void> tulisSatuBaris() async {
    final db = AppDatabase(AppDatabase.executorFile(berkas, kunci: kunci));
    await db.antreanDao.antre(
      clientUuid: '11111111-1111-4111-8111-111111111111',
      jenis: 'parkir',
      payloadJson: '{"x":1}',
      waktu: DateTime.utc(2027, 9, 1, 8),
    );
    await db.close();
  }

  group('Auth enkripsi', () {
    test('PRAGMA cipher tidak kosong saat dibuka dengan kunci', () async {
      final db = AppDatabase(AppDatabase.executorFile(berkas, kunci: kunci));
      final cipher = await db.customSelect('PRAGMA cipher;').getSingle();
      expect(cipher.data.values.first, isNotNull);
      expect(cipher.data.values.first.toString(), isNotEmpty);
      await db.close();
    });

    test('buka tanpa kunci gagal membaca data terenkripsi', () async {
      await tulisSatuBaris();
      final tanpaKunci = AppDatabase(NativeDatabase(berkas));
      await expectLater(
        tanpaKunci.antreanDao.semua(),
        throwsA(isA<SqliteException>()),
      );
      await tanpaKunci.close();
    });

    test('kunci salah gagal membaca data', () async {
      await tulisSatuBaris();
      final salah = AppDatabase(
        AppDatabase.executorFile(berkas, kunci: kunciSalah),
      );
      await expectLater(
        salah.antreanDao.semua(),
        throwsA(isA<SqliteException>()),
      );
      await salah.close();
    });

    test('kunci benar membaca kembali baris yang sama', () async {
      await tulisSatuBaris();
      final db = AppDatabase(AppDatabase.executorFile(berkas, kunci: kunci));
      final baris = await db.antreanDao.semua();
      expect(baris, hasLength(1));
      expect(baris.single.jenis, 'parkir');
      expect(baris.single.status, 'antre');
      await db.close();
    });

    test('kunci bukan 64 heksadesimal berhenti dengan pesan jelas', () async {
      final db = AppDatabase(AppDatabase.executorFile(berkas, kunci: 'pendek'));
      await expectLater(
        db.antreanDao.semua(),
        throwsA(
          isA<ArgumentError>().having(
            (e) => e.message,
            'pesan',
            'Kunci basis data harus 64 digit heksadesimal.',
          ),
        ),
      );
      await db.close();
    });
  });
}
