import 'package:drift/drift.dart';
import 'package:smarthaul/core/db/database.dart';

part 'antrean_dao.g.dart';

/// Status baris antrean sesuai docs/07.
enum StatusAntre { antre, terkirim, duplikat, ditolak }

@DriftAccessor(tables: [AntreanKejadian])
class AntreanDao extends DatabaseAccessor<AppDatabase> with _$AntreanDaoMixin {
  new(super.attachedDatabase);

  /// client_uuid lahir bersama baris, bukan saat kirim (docs/07).
  Future<void> antre({
    required String clientUuid,
    required String jenis,
    required String payloadJson,
    required DateTime waktu,
    String? targetId,
  }) {
    return into(antreanKejadian).insert(
      AntreanKejadianCompanion.insert(
        clientUuid: clientUuid,
        jenis: jenis,
        payload: payloadJson,
        waktu: waktu.toUtc().toIso8601String(),
        targetId: Value(targetId),
      ),
    );
  }

  /// Batch siap kirim: status antre dan backoff sudah lewat, maks 500.
  Future<List<AntreanKejadianData>> siapKirim(DateTime sekarang) {
    final batas = sekarang.toUtc().toIso8601String();
    return (select(antreanKejadian)
          ..where(
            (t) =>
                t.status.equals('antre') &
                (t.kirimBerikutnyaAt.isNull() |
                    t.kirimBerikutnyaAt.isSmallerOrEqualValue(batas)),
          )
          ..orderBy([(t) => OrderingTerm.asc(t.waktu)])
          ..limit(500))
        .get();
  }

  Future<void> tandai(String clientUuid, StatusAntre status) {
    return (update(antreanKejadian)
          ..where((t) => t.clientUuid.equals(clientUuid)))
        .write(
      AntreanKejadianCompanion(
        status: Value(status.name),
        kodeError: const Value(null),
        pesanError: const Value(null),
      ),
    );
  }

  Future<void> tandaiDitolak(
    String clientUuid,
    String? kodeError,
    String? pesanError,
  ) {
    return (update(antreanKejadian)
          ..where((t) => t.clientUuid.equals(clientUuid)))
        .write(
      AntreanKejadianCompanion(
        status: const Value('ditolak'),
        kodeError: Value(kodeError),
        pesanError: Value(pesanError),
      ),
    );
  }

  /// Galat sementara (jaringan/internal): baris TETAP antre, backoff maju.
  Future<void> jadwalkanUlang(String clientUuid, DateTime berikutnya) {
    return customStatement(
      'UPDATE antrean_kejadian SET percobaan = percobaan + 1, '
      'kirim_berikutnya_at = ? WHERE client_uuid = ?',
      [berikutnya.toUtc().toIso8601String(), clientUuid],
    );
  }

  Future<Map<String, int>> hitungPerStatus() async {
    final jumlah = antreanKejadian.clientUuid.count();
    final query = selectOnly(antreanKejadian)
      ..addColumns([antreanKejadian.status, jumlah])
      ..groupBy([antreanKejadian.status]);
    final baris = await query.get();
    return {
      for (final b in baris)
        b.read(antreanKejadian.status)!: b.read(jumlah)!,
    };
  }

  Stream<Map<String, int>> pantauPerStatus() {
    final jumlah = antreanKejadian.clientUuid.count();
    final query = selectOnly(antreanKejadian)
      ..addColumns([antreanKejadian.status, jumlah])
      ..groupBy([antreanKejadian.status]);
    return query.watch().map(
      (baris) => {
        for (final b in baris)
          b.read(antreanKejadian.status)!: b.read(jumlah)!,
      },
    );
  }

  Stream<List<AntreanKejadianData>> pantauSemua() {
    return (select(antreanKejadian)
          ..orderBy([(t) => OrderingTerm.desc(t.waktu)]))
        .watch();
  }

  /// Hanya untuk logout terkonfirmasi (docs/06 P-01), bukan karena galat.
  Future<void> hapusSemua() => delete(antreanKejadian).go();

  Future<List<AntreanKejadianData>> semua() {
    return (select(antreanKejadian)
          ..orderBy([(t) => OrderingTerm.desc(t.waktu)]))
        .get();
  }
}
