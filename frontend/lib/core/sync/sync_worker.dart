import 'dart:async';
import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:smarthaul/core/db/antrean_dao.dart';
import 'package:smarthaul/core/db/database.dart';
import 'package:smarthaul/core/errors/galat_api.dart';
import 'package:smarthaul/core/sync/status_sync.dart';
import 'package:smarthaul/core/sync/tarik_data.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

/// Satu-satunya pengirim kejadian (docs/08): konektivitas kembali,
/// timer 2 menit, atau tombol "Kirim sekarang". Fitur tidak punya
/// pengirim sendiri.
class SyncWorker {
  new({
    required this._api,
    required this._db,
    required this._tarik,
    required this._connectivity,
    required this._perangkatId,
  });

  final SyncApi _api;
  final AppDatabase _db;
  final TarikData _tarik;
  final Connectivity _connectivity;
  final Future<String> Function() _perangkatId;

  final _pengendali = StreamController<StatusSync>.broadcast();
  Timer? _timer;
  StreamSubscription<List<ConnectivityResult>>? _langganan;
  bool _sedangKirim = false;
  bool _sesiPerluDiperbarui = false;
  bool _dataLengkap = true;
  bool _peringatanInternal = false;
  DateTime? _terakhirPull;

  StatusSync terakhir = const StatusSync();

  Stream<StatusSync> get status => _pengendali.stream;

  void mulai() {
    _timer ??= Timer.periodic(const Duration(minutes: 2), (_) {
      unawaited(kirimSekarang());
    });
    _langganan ??= _connectivity.onConnectivityChanged.listen((hasil) {
      if (!hasil.contains(ConnectivityResult.none)) {
        unawaited(kirimSekarang());
      }
    });
    unawaited(_terbit());
  }

  Future<void> berhenti() async {
    _timer?.cancel();
    _timer = null;
    await _langganan?.cancel();
    _langganan = null;
    await _pengendali.close();
  }

  /// Jeda 10 detik × percobaan, maksimum 5 menit (docs/06 P-02).
  static Duration backoff(int percobaan) {
    return Duration(seconds: (10 * percobaan).clamp(10, 300));
  }

  Future<void> kirimSekarang() async {
    if (_sedangKirim) return;
    _sedangKirim = true;
    await _terbit();
    try {
      final siap = await _db.antreanDao.siapKirim(DateTime.now().toUtc());
      if (siap.isEmpty) {
        if (!_dataLengkap) await _pullDelta();
        return;
      }
      try {
        final respons = await _api.syncPushPost(
          syncPushRequest: SyncPushRequest(
            perangkatId: await _perangkatId(),
            item: [
              for (final baris in siap)
                SyncPushRequestItemInner(
                  clientUuid: baris.clientUuid,
                  jenis: SyncPushRequestItemInnerJenisEnum.values
                      .firstWhere((e) => e.value == baris.jenis),
                  targetId: baris.targetId,
                  payload:
                      (jsonDecode(baris.payload) as Map).cast<String, Object>(),
                  waktu: DateTime.parse(baris.waktu),
                ),
            ],
          ),
        );
        await _prosesHasil(respons.data!, siap);
        await _pullDelta();
      } on DioException catch (e) {
        await _tanganiGalat(GalatApi.dariDio(e), siap);
      } on GalatApi catch (g) {
        await _tanganiGalat(g, siap);
      }
    } finally {
      _sedangKirim = false;
      await _terbit();
    }
  }

  Future<void> _prosesHasil(
    SyncPushResponse hasil,
    List<AntreanKejadianData> terkirim,
  ) async {
    final perUuid = {
      for (final h in hasil.hasil ?? <SyncPushResponseHasilInner>[])
        h.clientUuid: h,
    };
    for (final baris in terkirim) {
      final h = perUuid[baris.clientUuid];
      if (h == null) continue;
      switch (h.status) {
        case SyncPushResponseHasilInnerStatusEnum.diterima:
          await _db.antreanDao.tandai(baris.clientUuid, StatusAntre.terkirim);
        case SyncPushResponseHasilInnerStatusEnum.duplikat:
          await _db.antreanDao.tandai(baris.clientUuid, StatusAntre.duplikat);
        case SyncPushResponseHasilInnerStatusEnum.ditolak:
          final galat = h.error;
          if (galat != null && galat.code == 'internal') {
            // Gangguan server, bukan kesalahan isian (docs/14): tetap antre.
            final percobaan = baris.percobaan + 1;
            if (percobaan >= 5) _peringatanInternal = true;
            await _db.antreanDao.jadwalkanUlang(
              baris.clientUuid,
              DateTime.now().toUtc().add(backoff(percobaan)),
            );
          } else {
            await _db.antreanDao.tandaiDitolak(
              baris.clientUuid,
              galat?.code,
              galat?.message,
            );
          }
        case null:
          break;
      }
    }
  }

  Future<void> _tanganiGalat(
    GalatApi g,
    List<AntreanKejadianData> siap,
  ) async {
    if (g.tidakSah) {
      // 401: antrean utuh, minta login saat online (docs/06 P-02).
      _sesiPerluDiperbarui = true;
      return;
    }
    final kini = DateTime.now().toUtc();
    for (final baris in siap) {
      await _db.antreanDao.jadwalkanUlang(
        baris.clientUuid,
        kini.add(backoff(baris.percobaan + 1)),
      );
    }
  }

  Future<void> _pullDelta() async {
    try {
      _terakhirPull = await _tarik.pull();
      _dataLengkap = true;
    } on GalatApi catch (g) {
      if (g.tidakSah) {
        _sesiPerluDiperbarui = true;
      } else {
        _dataLengkap = false;
      }
    }
  }

  /// Pull awal setelah login, dengan progres (docs/06 P-01).
  Future<void> pullAwal({
    void Function(int selesai, int total)? progres,
  }) async {
    try {
      _terakhirPull = await _tarik.pull(progres: progres);
      _dataLengkap = true;
    } on GalatApi catch (g) {
      if (g.tidakSah) _sesiPerluDiperbarui = true;
      _dataLengkap = false;
      rethrow;
    }
    await _terbit();
  }

  Future<void> sesiDiperbarui() async {
    _sesiPerluDiperbarui = false;
    await _terbit();
  }

  Future<void> _terbit() async {
    if (_pengendali.isClosed) return;
    final meta = await _db.metaSyncDao.baca();
    terakhir = StatusSync(
        jumlah: await _db.antreanDao.hitungPerStatus(),
        sedangKirim: _sedangKirim,
        sesiPerluDiperbarui: _sesiPerluDiperbarui,
        dataLengkap: _dataLengkap,
        terakhirPull: _terakhirPull ??
            DateTime.tryParse(meta.terakhirPullAt ?? ''),
        peringatanInternal: _peringatanInternal,
      );
    _pengendali.add(terakhir);
  }
}
