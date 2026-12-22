import 'dart:math';

/// UUID v4 acak aman; dipakai untuk client_uuid dan id instalasi.
/// Tanpa paket tambahan (docs/09 tidak memuat paket uuid).
String uuidAcak() {
  final acak = Random.secure();
  final b = List<int>.generate(16, (_) => acak.nextInt(256));
  b[6] = (b[6] & 0x0f) | 0x40;
  b[8] = (b[8] & 0x3f) | 0x80;
  final hex = b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();
  return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-'
      '${hex.substring(12, 16)}-${hex.substring(16, 20)}-${hex.substring(20)}';
}
