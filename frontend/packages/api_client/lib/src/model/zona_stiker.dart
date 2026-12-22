//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'zona_stiker.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ZonaStiker {
  /// Returns a new [ZonaStiker] instance.
  ZonaStiker({

    required  this.id,

    required  this.haulId,

    required  this.warna,

    required  this.nama,

     this.cakupanAsal,

     this.dasarResmi,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'haul_id',
    required: true,
    includeIfNull: false,
  )


  final String haulId;



  @JsonKey(
    
    name: r'warna',
    required: true,
    includeIfNull: false,
  )


  final ZonaStikerWarnaEnum warna;



  @JsonKey(
    
    name: r'nama',
    required: true,
    includeIfNull: false,
  )


  final String nama;



  @JsonKey(
    
    name: r'cakupan_asal',
    required: false,
    includeIfNull: false,
  )


  final List<String>? cakupanAsal;



  @JsonKey(
    
    name: r'dasar_resmi',
    required: false,
    includeIfNull: false,
  )


  final String? dasarResmi;





    @override
    bool operator ==(Object other) => identical(this, other) || other is ZonaStiker &&
      other.id == id &&
      other.haulId == haulId &&
      other.warna == warna &&
      other.nama == nama &&
      other.cakupanAsal == cakupanAsal &&
      other.dasarResmi == dasarResmi;

    @override
    int get hashCode =>
        id.hashCode +
        haulId.hashCode +
        warna.hashCode +
        nama.hashCode +
        cakupanAsal.hashCode +
        (dasarResmi == null ? 0 : dasarResmi.hashCode);

  factory ZonaStiker.fromJson(Map<String, dynamic> json) => _$ZonaStikerFromJson(json);

  Map<String, dynamic> toJson() => _$ZonaStikerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum ZonaStikerWarnaEnum {
@JsonValue(r'biru')
biru(r'biru'),
@JsonValue(r'merah')
merah(r'merah'),
@JsonValue(r'kuning')
kuning(r'kuning'),
@JsonValue(r'hijau')
hijau(r'hijau'),
@JsonValue(r'putih')
putih(r'putih'),
@JsonValue(r'lainnya')
lainnya(r'lainnya');

const ZonaStikerWarnaEnum(this.value);

final String value;

@override
String toString() => value;
}


