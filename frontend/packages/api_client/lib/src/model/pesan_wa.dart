//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:smarthaul_api/src/model/status_pesan_wa.dart';
import 'package:smarthaul_api/src/model/laporan_input.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pesan_wa.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PesanWa {
  /// Returns a new [PesanWa] instance.
  PesanWa({

     this.id,

     this.waMsgId,

     this.dariHpTersamar,

     this.isi,

     this.diterimaAt,

     this.jenis,

     this.drafAi,

     this.keyakinanAi,

     this.status,

     this.laporanId,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'wa_msg_id',
    required: false,
    includeIfNull: false,
  )


  final String? waMsgId;



  @JsonKey(
    
    name: r'dari_hp_tersamar',
    required: false,
    includeIfNull: false,
  )


  final String? dariHpTersamar;



  @JsonKey(
    
    name: r'isi',
    required: false,
    includeIfNull: false,
  )


  final String? isi;



  @JsonKey(
    
    name: r'diterima_at',
    required: false,
    includeIfNull: false,
  )


  final DateTime? diterimaAt;



  @JsonKey(
    
    name: r'jenis',
    required: false,
    includeIfNull: false,
  )


  final PesanWaJenisEnum? jenis;



  @JsonKey(
    
    name: r'draf_ai',
    required: false,
    includeIfNull: false,
  )


  final LaporanInput? drafAi;



  @JsonKey(
    
    name: r'keyakinan_ai',
    required: false,
    includeIfNull: false,
  )


  final num? keyakinanAi;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  )


  final StatusPesanWa? status;



  @JsonKey(
    
    name: r'laporan_id',
    required: false,
    includeIfNull: false,
  )


  final String? laporanId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is PesanWa &&
      other.id == id &&
      other.waMsgId == waMsgId &&
      other.dariHpTersamar == dariHpTersamar &&
      other.isi == isi &&
      other.diterimaAt == diterimaAt &&
      other.jenis == jenis &&
      other.drafAi == drafAi &&
      other.keyakinanAi == keyakinanAi &&
      other.status == status &&
      other.laporanId == laporanId;

    @override
    int get hashCode =>
        id.hashCode +
        waMsgId.hashCode +
        dariHpTersamar.hashCode +
        isi.hashCode +
        diterimaAt.hashCode +
        jenis.hashCode +
        (drafAi == null ? 0 : drafAi.hashCode) +
        (keyakinanAi == null ? 0 : keyakinanAi.hashCode) +
        status.hashCode +
        (laporanId == null ? 0 : laporanId.hashCode);

  factory PesanWa.fromJson(Map<String, dynamic> json) => _$PesanWaFromJson(json);

  Map<String, dynamic> toJson() => _$PesanWaToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum PesanWaJenisEnum {
@JsonValue(r'laporan')
laporan(r'laporan'),
@JsonValue(r'tanya')
tanya(r'tanya'),
@JsonValue(r'lainnya')
lainnya(r'lainnya');

const PesanWaJenisEnum(this.value);

final String value;

@override
String toString() => value;
}


