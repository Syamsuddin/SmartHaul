//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'sync_push_request_item_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SyncPushRequestItemInner {
  /// Returns a new [SyncPushRequestItemInner] instance.
  SyncPushRequestItemInner({

    required  this.clientUuid,

    required  this.jenis,

     this.targetId,

    required  this.payload,

    required  this.waktu,
  });

  @JsonKey(
    
    name: r'client_uuid',
    required: true,
    includeIfNull: false,
  )


  final String clientUuid;



  @JsonKey(
    
    name: r'jenis',
    required: true,
    includeIfNull: false,
  )


  final SyncPushRequestItemInnerJenisEnum jenis;



      /// id KP/barang/dapur/posko kesehatan/jalur/fasilitas
  @JsonKey(
    
    name: r'target_id',
    required: false,
    includeIfNull: false,
  )


  final String? targetId;



      /// body sesuai endpoint asalnya
  @JsonKey(
    
    name: r'payload',
    required: true,
    includeIfNull: false,
  )


  final Map<String, Object> payload;



  @JsonKey(
    
    name: r'waktu',
    required: true,
    includeIfNull: false,
  )


  final DateTime waktu;





    @override
    bool operator ==(Object other) => identical(this, other) || other is SyncPushRequestItemInner &&
      other.clientUuid == clientUuid &&
      other.jenis == jenis &&
      other.targetId == targetId &&
      other.payload == payload &&
      other.waktu == waktu;

    @override
    int get hashCode =>
        clientUuid.hashCode +
        jenis.hashCode +
        (targetId == null ? 0 : targetId.hashCode) +
        payload.hashCode +
        waktu.hashCode;

  factory SyncPushRequestItemInner.fromJson(Map<String, dynamic> json) => _$SyncPushRequestItemInnerFromJson(json);

  Map<String, dynamic> toJson() => _$SyncPushRequestItemInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum SyncPushRequestItemInnerJenisEnum {
@JsonValue(r'mutasi_parkir')
mutasiParkir(r'mutasi_parkir'),
@JsonValue(r'mutasi_logistik')
mutasiLogistik(r'mutasi_logistik'),
@JsonValue(r'produksi_dapur')
produksiDapur(r'produksi_dapur'),
@JsonValue(r'kunjungan')
kunjungan(r'kunjungan'),
@JsonValue(r'kondisi_jalur')
kondisiJalur(r'kondisi_jalur'),
@JsonValue(r'kondisi_fasilitas')
kondisiFasilitas(r'kondisi_fasilitas'),
@JsonValue(r'laporan')
laporan(r'laporan'),
@JsonValue(r'checkin')
checkin(r'checkin');

const SyncPushRequestItemInnerJenisEnum(this.value);

final String value;

@override
String toString() => value;
}


