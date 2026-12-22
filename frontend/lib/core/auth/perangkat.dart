import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:smarthaul/core/sync/uuid.dart';

/// Identitas perangkat untuk login & sync (docs/06 P-01).
/// Label = sistem operasi + id instalasi; model perangkat fisik menyusul
/// bila paket device_info disetujui lewat docs/09 [ASUMSI P2].
class Perangkat {
  new(this._storage);

  static const kunciId = 'perangkat_id_smarthaul';

  final FlutterSecureStorage _storage;

  Future<String> id() async {
    final ada = await _storage.read(key: kunciId);
    if (ada != null && ada.isNotEmpty) return ada;
    final baru = uuidAcak();
    await _storage.write(key: kunciId, value: baru);
    return baru;
  }

  Future<String> label() async {
    final os = kIsWeb ? 'web' : Platform.operatingSystem;
    return '$os ${await id()}';
  }
}
