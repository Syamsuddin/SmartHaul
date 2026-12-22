//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';


enum JenisLaporan {
      @JsonValue(r'anak_hilang')
      anakHilang(r'anak_hilang'),
      @JsonValue(r'barang_hilang')
      barangHilang(r'barang_hilang'),
      @JsonValue(r'medis')
      medis(r'medis'),
      @JsonValue(r'insiden')
      insiden(r'insiden'),
      @JsonValue(r'kemacetan')
      kemacetan(r'kemacetan'),
      @JsonValue(r'lainnya')
      lainnya(r'lainnya');

  const JenisLaporan(this.value);

  final String value;

  @override
  String toString() => value;
}
