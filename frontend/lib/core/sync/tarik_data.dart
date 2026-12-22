import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:smarthaul/core/db/acuan_dao.dart';
import 'package:smarthaul/core/db/database.dart';
import 'package:smarthaul/core/errors/galat_api.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

/// Pull penuh/delta (docs/06 P-01): sejak = server_time pull terakhir,
/// bukan jam perangkat. Gagal di tengah → tidak ada penanda waktu baru,
/// pemanggil menandai "data belum lengkap" dan mengulang otomatis.
class TarikData {
  new({required this._api, required this._db});

  final SyncApi _api;
  final AppDatabase _db;

  static final epoch = DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);

  Future<DateTime> pull({
    void Function(int selesai, int total)? progres,
  }) async {
    final meta = await _db.metaSyncDao.baca();
    final sejak = DateTime.tryParse(meta.terakhirPullAt ?? '') ?? epoch;
    final SyncPullResponse data;
    try {
      final respons = await _api.syncPullGet(sejak: sejak);
      data = respons.data!;
    } on DioException catch (e) {
      throw GalatApi.dariDio(e);
    }

    final serverTime = data.serverTime ?? DateTime.now().toUtc();
    final waktu = serverTime.toIso8601String();
    const total = 13;
    var selesai = 0;

    Future<void> ganti<T>(
      String koleksi,
      List<T>? items,
      String Function(T) id,
      Map<String, dynamic> Function(T) toJson,
    ) async {
      await _db.acuanDao.gantiKoleksi(koleksi, [
        for (final item in items ?? <T>[])
          BarisAcuan(
            id: id(item),
            payload: jsonEncode(toJson(item)),
            updatedAt: waktu,
          ),
      ]);
      selesai++;
      progres?.call(selesai, total);
    }

    await ganti('haul', data.haul == null ? <Haul>[] : [data.haul!],
        (h) => h.id, (h) => h.toJson());
    await ganti('penugasan', data.penugasan, (p) => p.id, (p) => p.toJson());
    await ganti('kantong_parkir', data.kantongParkir, (k) => k.id,
        (k) => k.toJson());
    await ganti(
        'zona_stiker', data.zonaStiker, (z) => z.id, (z) => z.toJson());
    await ganti('barang', data.barang, (b) => b.id, (b) => b.toJson());
    await ganti('dapur', data.dapur, (d) => d.id, (d) => d.toJson());
    await ganti('posko', data.posko, (p) => p.id, (p) => p.toJson());
    await ganti('subposko', data.subposko, (s) => s.id, (s) => s.toJson());
    await ganti('posko_kesehatan', data.poskoKesehatan, (p) => p.id,
        (p) => p.toJson());
    await ganti('fasilitas_kebersihan', data.fasilitasKebersihan, (f) => f.id,
        (f) => f.toJson());
    await ganti('jalur', data.jalur, (j) => j.id, (j) => j.toJson());
    await ganti(
        'laporan_saya', data.laporanSaya, (l) => l.id, (l) => l.toJson());
    await ganti(
        'pengumuman', data.pengumuman, (p) => p.id, (p) => p.toJson());

    for (final hapus in data.dihapus ?? <SyncPullResponseDihapusInner>[]) {
      final tabel = hapus.tabel;
      final id = hapus.id;
      if (tabel != null && id != null) {
        await _db.acuanDao.hapusEntri(tabel, id);
      }
    }

    await _db.metaSyncDao.perbarui(
      terakhirPullAt: waktu,
      haulId: data.haul?.id ?? meta.haulId,
    );
    return serverTime;
  }
}
