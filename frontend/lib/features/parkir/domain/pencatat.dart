import 'package:smarthaul_api/smarthaul_api.dart';

/// Langkah ketukan: Bus/R4 +1, R2 +5 (docs/06 P-03).
const r2Step = 5;

int langkahUntuk(JenisKendaraan jenis) =>
    jenis == JenisKendaraan.r2 ? r2Step : 1;

/// Undo hanya dalam 5 detik sejak ketukan (docs/26 GridPencatat).
bool bolehUndo(DateTime waktuKetuk, DateTime kini) =>
    kini.difference(waktuKetuk) <= const Duration(seconds: 5);

/// Undo = kejadian balik ber-uuid baru, bukan penghapusan (docs/06 P-03).
MutasiParkirInput balikMutasi(
  MutasiParkirInput asal, {
  required String clientUuid,
  required DateTime waktu,
}) {
  return MutasiParkirInput(
    arah: asal.arah == MutasiParkirInputArahEnum.masuk
        ? MutasiParkirInputArahEnum.keluar
        : MutasiParkirInputArahEnum.masuk,
    jenis: asal.jenis,
    jumlah: asal.jumlah,
    zonaStikerId: asal.zonaStikerId,
    clientUuid: clientUuid,
    waktu: waktu,
  );
}
