/// Keadaan sync untuk BannerSinkron & halaman Status sinkronisasi.
class StatusSync {
  const new({
    this.jumlah = const {},
    this.sedangKirim = false,
    this.sesiPerluDiperbarui = false,
    this.dataLengkap = true,
    this.terakhirPull,
    this.peringatanInternal = false,
  });

  final Map<String, int> jumlah;
  final bool sedangKirim;
  final bool sesiPerluDiperbarui;
  final bool dataLengkap;
  final DateTime? terakhirPull;

  /// Item `internal` gagal ≥ 5 kali (docs/14): tampilkan peringatan.
  final bool peringatanInternal;

  int get antre => jumlah['antre'] ?? 0;
  int get terkirim => jumlah['terkirim'] ?? 0;
  int get duplikat => jumlah['duplikat'] ?? 0;
  int get ditolak => jumlah['ditolak'] ?? 0;
}
