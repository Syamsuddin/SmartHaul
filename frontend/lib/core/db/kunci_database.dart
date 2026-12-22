import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Kunci basis data lokal: 32 byte acak, lahir sekali per pemasangan,
/// disimpan di penyimpanan aman (bukan SharedPreferences — docs/09).
class KunciDatabase {
  new(this._storage);

  static const namaKunci = 'kunci_db_smarthaul';

  final FlutterSecureStorage _storage;

  Future<String> ambilAtauBuat() async {
    final ada = await _storage.read(key: namaKunci);
    if (ada != null && RegExp(r'^[0-9a-f]{64}$').hasMatch(ada)) {
      return ada;
    }
    final acak = Random.secure();
    final hex = List<int>.generate(32, (_) => acak.nextInt(256))
        .map((b) => b.toRadixString(16).padLeft(2, '0'))
        .join();
    await _storage.write(key: namaKunci, value: hex);
    return hex;
  }

  Future<void> hapus() => _storage.delete(key: namaKunci);
}
