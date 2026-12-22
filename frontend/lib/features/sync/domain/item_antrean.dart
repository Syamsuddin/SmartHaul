/// Baris antrean untuk halaman Status sinkronisasi (domain, tanpa drift).
class ItemAntrean {
  const new({
    required this.clientUuid,
    required this.jenis,
    required this.waktu,
    required this.status,
    this.kodeError,
    this.pesanError,
    this.percobaan = 0,
  });

  final String clientUuid;
  final String jenis;
  final DateTime waktu;
  final String status;
  final String? kodeError;
  final String? pesanError;
  final int percobaan;
}
