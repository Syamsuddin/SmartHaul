import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:smarthaul/core/sync/uuid.dart';
import 'package:smarthaul/features/parkir/data/repositori_parkir_provider.dart';
import 'package:smarthaul/features/parkir/domain/pencatat.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

part 'pencatat_provider.g.dart';

class KetukanTerakhir {
  const new({required this.input, required this.waktuKetuk});

  final MutasiParkirInput input;
  final DateTime waktuKetuk;
}

class NegaraPencatat {
  const new({
    this.kantong,
    this.arah = MutasiParkirInputArahEnum.masuk,
    this.terakhir,
  });

  final KantongParkir? kantong;
  final MutasiParkirInputArahEnum arah;
  final KetukanTerakhir? terakhir;
}

/// State layar pencatat: KP terpilih, arah, dan ketukan terakhir untuk undo.
/// Pengiriman tetap milik SyncWorker (docs/08) — notifier hanya mengantre.
@riverpod
class Pencatat extends _$Pencatat {
  @override
  NegaraPencatat build() => const NegaraPencatat();

  void pilihKantong(KantongParkir kp) {
    state = NegaraPencatat(kantong: kp, arah: state.arah);
  }

  void setArah(MutasiParkirInputArahEnum arah) {
    state = NegaraPencatat(
      kantong: state.kantong,
      arah: arah,
      terakhir: state.terakhir,
    );
  }

  Future<void> ketuk(JenisKendaraan jenis, {ZonaStiker? stiker}) async {
    final kp = state.kantong;
    final repo = ref.read(repositoriParkirProvider).value;
    if (kp == null || repo == null) return;
    final kini = DateTime.now().toUtc();
    final jumlah = langkahUntuk(jenis);
    final uuid = await repo.catatMutasi(
      kantongParkirId: kp.id,
      arah: state.arah,
      jenis: jenis,
      jumlah: jumlah,
      zonaStikerId: stiker?.id,
      waktu: kini,
    );
    await HapticFeedback.lightImpact();
    state = NegaraPencatat(
      kantong: kp,
      arah: state.arah,
      terakhir: KetukanTerakhir(
        input: MutasiParkirInput(
          arah: state.arah,
          jenis: jenis,
          jumlah: jumlah,
          zonaStikerId: stiker?.id,
          clientUuid: uuid,
          waktu: kini,
        ),
        waktuKetuk: kini,
      ),
    );
  }

  /// Undo ≤ 5 detik: kejadian balik, bukan penghapusan (docs/06 P-03).
  Future<bool> undo() async {
    final terakhir = state.terakhir;
    final repo = ref.read(repositoriParkirProvider).value;
    if (terakhir == null || repo == null) return false;
    final kini = DateTime.now().toUtc();
    if (!bolehUndo(terakhir.waktuKetuk, kini)) return false;
    final balik = balikMutasi(
      terakhir.input,
      clientUuid: uuidAcak(),
      waktu: kini,
    );
    await repo.catatMutasi(
      kantongParkirId: state.kantong!.id,
      arah: balik.arah,
      jenis: balik.jenis,
      jumlah: balik.jumlah,
      zonaStikerId: balik.zonaStikerId,
      clientUuid: balik.clientUuid,
      waktu: kini,
    );
    await HapticFeedback.lightImpact();
    state = NegaraPencatat(kantong: state.kantong, arah: state.arah);
    return true;
  }
}
