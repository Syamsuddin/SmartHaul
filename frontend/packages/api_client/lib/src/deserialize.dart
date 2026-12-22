import 'package:smarthaul_api/src/model/ai_ringkasan_get200_response.dart';
import 'package:smarthaul_api/src/model/ai_ringkasan_post202_response.dart';
import 'package:smarthaul_api/src/model/ai_ringkasan_post_request.dart';
import 'package:smarthaul_api/src/model/barang.dart';
import 'package:smarthaul_api/src/model/barang_get200_response.dart';
import 'package:smarthaul_api/src/model/barang_input.dart';
import 'package:smarthaul_api/src/model/checkin_post_request.dart';
import 'package:smarthaul_api/src/model/dapur.dart';
import 'package:smarthaul_api/src/model/dapur_get200_response.dart';
import 'package:smarthaul_api/src/model/dapur_input.dart';
import 'package:smarthaul_api/src/model/dasbor.dart';
import 'package:smarthaul_api/src/model/dasbor_dapur.dart';
import 'package:smarthaul_api/src/model/dasbor_jalur.dart';
import 'package:smarthaul_api/src/model/dasbor_kesehatan.dart';
import 'package:smarthaul_api/src/model/dasbor_laporan.dart';
import 'package:smarthaul_api/src/model/dasbor_logistik.dart';
import 'package:smarthaul_api/src/model/dasbor_parkir.dart';
import 'package:smarthaul_api/src/model/dasbor_relawan.dart';
import 'package:smarthaul_api/src/model/dasbor_sinkron.dart';
import 'package:smarthaul_api/src/model/data_historis.dart';
import 'package:smarthaul_api/src/model/data_historis_get200_response.dart';
import 'package:smarthaul_api/src/model/data_historis_input.dart';
import 'package:smarthaul_api/src/model/error.dart';
import 'package:smarthaul_api/src/model/fasilitas_kebersihan.dart';
import 'package:smarthaul_api/src/model/fasilitas_kebersihan_get200_response.dart';
import 'package:smarthaul_api/src/model/fasilitas_kebersihan_input.dart';
import 'package:smarthaul_api/src/model/feature_collection.dart';
import 'package:smarthaul_api/src/model/feature_collection_features_inner.dart';
import 'package:smarthaul_api/src/model/haul.dart';
import 'package:smarthaul_api/src/model/haul_get200_response.dart';
import 'package:smarthaul_api/src/model/haul_input.dart';
import 'package:smarthaul_api/src/model/inline_object.dart';
import 'package:smarthaul_api/src/model/inline_object1.dart';
import 'package:smarthaul_api/src/model/isi_error.dart';
import 'package:smarthaul_api/src/model/jalur.dart';
import 'package:smarthaul_api/src/model/jalur_get200_response.dart';
import 'package:smarthaul_api/src/model/jalur_input.dart';
import 'package:smarthaul_api/src/model/kantong_parkir.dart';
import 'package:smarthaul_api/src/model/kantong_parkir_get200_response.dart';
import 'package:smarthaul_api/src/model/kantong_parkir_input.dart';
import 'package:smarthaul_api/src/model/kantong_parkir_kapasitas.dart';
import 'package:smarthaul_api/src/model/kondisi_jalur.dart';
import 'package:smarthaul_api/src/model/kondisi_jalur_input.dart';
import 'package:smarthaul_api/src/model/kunjungan_input.dart';
import 'package:smarthaul_api/src/model/laporan.dart';
import 'package:smarthaul_api/src/model/laporan_data_anak.dart';
import 'package:smarthaul_api/src/model/laporan_get200_response.dart';
import 'package:smarthaul_api/src/model/laporan_id_tugaskan_post_request.dart';
import 'package:smarthaul_api/src/model/laporan_input.dart';
import 'package:smarthaul_api/src/model/laporan_input_data_anak.dart';
import 'package:smarthaul_api/src/model/laporan_patch.dart';
import 'package:smarthaul_api/src/model/line_string.dart';
import 'package:smarthaul_api/src/model/login_request.dart';
import 'package:smarthaul_api/src/model/login_response.dart';
import 'package:smarthaul_api/src/model/mutasi_logistik.dart';
import 'package:smarthaul_api/src/model/mutasi_logistik_get200_response.dart';
import 'package:smarthaul_api/src/model/mutasi_logistik_input.dart';
import 'package:smarthaul_api/src/model/mutasi_parkir_input.dart';
import 'package:smarthaul_api/src/model/organisasi.dart';
import 'package:smarthaul_api/src/model/organisasi_input.dart';
import 'package:smarthaul_api/src/model/paginated.dart';
import 'package:smarthaul_api/src/model/paginated_meta.dart';
import 'package:smarthaul_api/src/model/pengguna.dart';
import 'package:smarthaul_api/src/model/pengguna_input.dart';
import 'package:smarthaul_api/src/model/penginapan.dart';
import 'package:smarthaul_api/src/model/penginapan_get200_response.dart';
import 'package:smarthaul_api/src/model/penginapan_input.dart';
import 'package:smarthaul_api/src/model/pengumuman.dart';
import 'package:smarthaul_api/src/model/pengumuman_get200_response.dart';
import 'package:smarthaul_api/src/model/pengumuman_id_terbitkan_post_request.dart';
import 'package:smarthaul_api/src/model/pengumuman_input.dart';
import 'package:smarthaul_api/src/model/penugasan.dart';
import 'package:smarthaul_api/src/model/penugasan_get200_response.dart';
import 'package:smarthaul_api/src/model/penugasan_input.dart';
import 'package:smarthaul_api/src/model/persimpangan.dart';
import 'package:smarthaul_api/src/model/persimpangan_get200_response.dart';
import 'package:smarthaul_api/src/model/persimpangan_input.dart';
import 'package:smarthaul_api/src/model/pesan_wa.dart';
import 'package:smarthaul_api/src/model/pesan_wa_get200_response.dart';
import 'package:smarthaul_api/src/model/point.dart';
import 'package:smarthaul_api/src/model/polygon.dart';
import 'package:smarthaul_api/src/model/posko.dart';
import 'package:smarthaul_api/src/model/posko_get200_response.dart';
import 'package:smarthaul_api/src/model/posko_input.dart';
import 'package:smarthaul_api/src/model/posko_kesehatan.dart';
import 'package:smarthaul_api/src/model/posko_kesehatan_get200_response.dart';
import 'package:smarthaul_api/src/model/posko_kesehatan_input.dart';
import 'package:smarthaul_api/src/model/prediksi.dart';
import 'package:smarthaul_api/src/model/prediksi_get200_response.dart';
import 'package:smarthaul_api/src/model/produksi_dapur_input.dart';
import 'package:smarthaul_api/src/model/publik_chat_post200_response.dart';
import 'package:smarthaul_api/src/model/publik_chat_post_request.dart';
import 'package:smarthaul_api/src/model/rekap.dart';
import 'package:smarthaul_api/src/model/rekap_baris_inner.dart';
import 'package:smarthaul_api/src/model/rekap_kendaraan.dart';
import 'package:smarthaul_api/src/model/rekap_kendaraan_get200_response.dart';
import 'package:smarthaul_api/src/model/relawan.dart';
import 'package:smarthaul_api/src/model/relawan_get200_response.dart';
import 'package:smarthaul_api/src/model/relawan_id_verifikasi_post_request.dart';
import 'package:smarthaul_api/src/model/relawan_impor_post202_response.dart';
import 'package:smarthaul_api/src/model/relawan_impor_post202_response_galat_inner.dart';
import 'package:smarthaul_api/src/model/relawan_input.dart';
import 'package:smarthaul_api/src/model/ringkasan_ai.dart';
import 'package:smarthaul_api/src/model/ringkasan_ai_rekomendasi_inner.dart';
import 'package:smarthaul_api/src/model/rute.dart';
import 'package:smarthaul_api/src/model/rute_get200_response.dart';
import 'package:smarthaul_api/src/model/rute_id_jalur_put_request.dart';
import 'package:smarthaul_api/src/model/rute_id_jalur_put_request_jalur_inner.dart';
import 'package:smarthaul_api/src/model/rute_input.dart';
import 'package:smarthaul_api/src/model/rute_jalur_inner.dart';
import 'package:smarthaul_api/src/model/snapshot_publik.dart';
import 'package:smarthaul_api/src/model/snapshot_publik_haul.dart';
import 'package:smarthaul_api/src/model/snapshot_publik_jalur_ditutup_inner.dart';
import 'package:smarthaul_api/src/model/snapshot_publik_kantong_parkir_inner.dart';
import 'package:smarthaul_api/src/model/snapshot_publik_pengumuman_inner.dart';
import 'package:smarthaul_api/src/model/snapshot_publik_rute_inner.dart';
import 'package:smarthaul_api/src/model/snapshot_publik_tautan_inner.dart';
import 'package:smarthaul_api/src/model/snapshot_publik_zona_stiker_inner.dart';
import 'package:smarthaul_api/src/model/subposko.dart';
import 'package:smarthaul_api/src/model/subposko_get200_response.dart';
import 'package:smarthaul_api/src/model/subposko_input.dart';
import 'package:smarthaul_api/src/model/sync_pull_response.dart';
import 'package:smarthaul_api/src/model/sync_pull_response_dihapus_inner.dart';
import 'package:smarthaul_api/src/model/sync_push_request.dart';
import 'package:smarthaul_api/src/model/sync_push_request_item_inner.dart';
import 'package:smarthaul_api/src/model/sync_push_response.dart';
import 'package:smarthaul_api/src/model/sync_push_response_hasil_inner.dart';
import 'package:smarthaul_api/src/model/wilayah.dart';
import 'package:smarthaul_api/src/model/wilayah_get200_response.dart';
import 'package:smarthaul_api/src/model/zona_koordinasi.dart';
import 'package:smarthaul_api/src/model/zona_koordinasi_get200_response.dart';
import 'package:smarthaul_api/src/model/zona_koordinasi_input.dart';
import 'package:smarthaul_api/src/model/zona_stiker.dart';
import 'package:smarthaul_api/src/model/zona_stiker_get200_response.dart';
import 'package:smarthaul_api/src/model/zona_stiker_input.dart';

final _regList = RegExp(r'^List<(.*)>$');
final _regSet = RegExp(r'^Set<(.*)>$');
final _regMap = RegExp(r'^Map<String,(.*)>$');

  ReturnType deserialize<ReturnType, BaseType>(dynamic value, String targetType, {bool growable= true}) {
      switch (targetType) {
        case 'String':
          return '$value' as ReturnType;
        case 'int':
          return (value is int ? value : int.parse('$value')) as ReturnType;
        case 'bool':
          if (value is bool) {
            return value as ReturnType;
          }
          final valueString = '$value'.toLowerCase();
          return (valueString == 'true' || valueString == '1') as ReturnType;
        case 'double':
          return (value is double ? value : double.parse('$value')) as ReturnType;
        case 'AiRingkasanGet200Response':
          return AiRingkasanGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AiRingkasanPost202Response':
          return AiRingkasanPost202Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'AiRingkasanPostRequest':
          return AiRingkasanPostRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Barang':
          return Barang.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'BarangGet200Response':
          return BarangGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'BarangInput':
          return BarangInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'CheckinPostRequest':
          return CheckinPostRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Dapur':
          return Dapur.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DapurGet200Response':
          return DapurGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DapurInput':
          return DapurInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Dasbor':
          return Dasbor.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DasborDapur':
          return DasborDapur.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DasborJalur':
          return DasborJalur.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DasborKesehatan':
          return DasborKesehatan.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DasborLaporan':
          return DasborLaporan.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DasborLogistik':
          return DasborLogistik.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DasborParkir':
          return DasborParkir.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DasborRelawan':
          return DasborRelawan.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DasborSinkron':
          return DasborSinkron.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DataHistoris':
          return DataHistoris.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DataHistorisGet200Response':
          return DataHistorisGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'DataHistorisInput':
          return DataHistorisInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Error':
          return Error.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Fase':
          
          
        case 'FasilitasKebersihan':
          return FasilitasKebersihan.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'FasilitasKebersihanGet200Response':
          return FasilitasKebersihanGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'FasilitasKebersihanInput':
          return FasilitasKebersihanInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'FeatureCollection':
          return FeatureCollection.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'FeatureCollectionFeaturesInner':
          return FeatureCollectionFeaturesInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Haul':
          return Haul.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'HaulGet200Response':
          return HaulGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'HaulInput':
          return HaulInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'InlineObject':
          return InlineObject.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'InlineObject1':
          return InlineObject1.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'IsiError':
          return IsiError.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Jalur':
          return Jalur.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'JalurGet200Response':
          return JalurGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'JalurInput':
          return JalurInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'JenisFasilitas':
          
          
        case 'JenisKendaraan':
          
          
        case 'JenisLaporan':
          
          
        case 'KantongParkir':
          return KantongParkir.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'KantongParkirGet200Response':
          return KantongParkirGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'KantongParkirInput':
          return KantongParkirInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'KantongParkirKapasitas':
          return KantongParkirKapasitas.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'KondisiFasilitas':
          
          
        case 'KondisiJalur':
          return KondisiJalur.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'KondisiJalurInput':
          return KondisiJalurInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'KunjunganInput':
          return KunjunganInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Laporan':
          return Laporan.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'LaporanDataAnak':
          return LaporanDataAnak.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'LaporanGet200Response':
          return LaporanGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'LaporanIdTugaskanPostRequest':
          return LaporanIdTugaskanPostRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'LaporanInput':
          return LaporanInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'LaporanInputDataAnak':
          return LaporanInputDataAnak.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'LaporanPatch':
          return LaporanPatch.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'LineString':
          return LineString.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'LoginRequest':
          return LoginRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'LoginResponse':
          return LoginResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Modul':
          
          
        case 'MutasiLogistik':
          return MutasiLogistik.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MutasiLogistikGet200Response':
          return MutasiLogistikGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MutasiLogistikInput':
          return MutasiLogistikInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'MutasiParkirInput':
          return MutasiParkirInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Organisasi':
          return Organisasi.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'OrganisasiInput':
          return OrganisasiInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Paginated':
          return Paginated.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PaginatedMeta':
          return PaginatedMeta.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Pengguna':
          return Pengguna.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PenggunaInput':
          return PenggunaInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Penginapan':
          return Penginapan.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PenginapanGet200Response':
          return PenginapanGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PenginapanInput':
          return PenginapanInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Pengumuman':
          return Pengumuman.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PengumumanGet200Response':
          return PengumumanGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PengumumanIdTerbitkanPostRequest':
          return PengumumanIdTerbitkanPostRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PengumumanInput':
          return PengumumanInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Penugasan':
          return Penugasan.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PenugasanGet200Response':
          return PenugasanGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PenugasanInput':
          return PenugasanInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Peran':
          
          
        case 'Persimpangan':
          return Persimpangan.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PersimpanganGet200Response':
          return PersimpanganGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PersimpanganInput':
          return PersimpanganInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PesanWa':
          return PesanWa.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PesanWaGet200Response':
          return PesanWaGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Point':
          return Point.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Polygon':
          return Polygon.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Posko':
          return Posko.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PoskoGet200Response':
          return PoskoGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PoskoInput':
          return PoskoInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PoskoKesehatan':
          return PoskoKesehatan.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PoskoKesehatanGet200Response':
          return PoskoKesehatanGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PoskoKesehatanInput':
          return PoskoKesehatanInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Prediksi':
          return Prediksi.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PrediksiGet200Response':
          return PrediksiGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Prioritas':
          
          
        case 'ProduksiDapurInput':
          return ProduksiDapurInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PublikChatPost200Response':
          return PublikChatPost200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'PublikChatPostRequest':
          return PublikChatPostRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Rekap':
          return Rekap.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RekapBarisInner':
          return RekapBarisInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RekapKendaraan':
          return RekapKendaraan.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RekapKendaraanGet200Response':
          return RekapKendaraanGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Relawan':
          return Relawan.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RelawanGet200Response':
          return RelawanGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RelawanIdVerifikasiPostRequest':
          return RelawanIdVerifikasiPostRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RelawanImporPost202Response':
          return RelawanImporPost202Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RelawanImporPost202ResponseGalatInner':
          return RelawanImporPost202ResponseGalatInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RelawanInput':
          return RelawanInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RingkasanAi':
          return RingkasanAi.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RingkasanAiRekomendasiInner':
          return RingkasanAiRekomendasiInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Rute':
          return Rute.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RuteGet200Response':
          return RuteGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RuteIdJalurPutRequest':
          return RuteIdJalurPutRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RuteIdJalurPutRequestJalurInner':
          return RuteIdJalurPutRequestJalurInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RuteInput':
          return RuteInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'RuteJalurInner':
          return RuteJalurInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SnapshotPublik':
          return SnapshotPublik.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SnapshotPublikHaul':
          return SnapshotPublikHaul.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SnapshotPublikJalurDitutupInner':
          return SnapshotPublikJalurDitutupInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SnapshotPublikKantongParkirInner':
          return SnapshotPublikKantongParkirInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SnapshotPublikPengumumanInner':
          return SnapshotPublikPengumumanInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SnapshotPublikRuteInner':
          return SnapshotPublikRuteInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SnapshotPublikTautanInner':
          return SnapshotPublikTautanInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SnapshotPublikZonaStikerInner':
          return SnapshotPublikZonaStikerInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'StatusJalur':
          
          
        case 'StatusKeanggotaan':
          
          
        case 'StatusLaporan':
          
          
        case 'StatusPesanWa':
          
          
        case 'Subposko':
          return Subposko.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SubposkoGet200Response':
          return SubposkoGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SubposkoInput':
          return SubposkoInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SyncPullResponse':
          return SyncPullResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SyncPullResponseDihapusInner':
          return SyncPullResponseDihapusInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SyncPushRequest':
          return SyncPushRequest.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SyncPushRequestItemInner':
          return SyncPushRequestItemInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SyncPushResponse':
          return SyncPushResponse.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'SyncPushResponseHasilInner':
          return SyncPushResponseHasilInner.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'Wilayah':
          return Wilayah.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'WilayahGet200Response':
          return WilayahGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ZonaKoordinasi':
          return ZonaKoordinasi.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ZonaKoordinasiGet200Response':
          return ZonaKoordinasiGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ZonaKoordinasiInput':
          return ZonaKoordinasiInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ZonaStiker':
          return ZonaStiker.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ZonaStikerGet200Response':
          return ZonaStikerGet200Response.fromJson(value as Map<String, dynamic>) as ReturnType;
        case 'ZonaStikerInput':
          return ZonaStikerInput.fromJson(value as Map<String, dynamic>) as ReturnType;
        default:
          RegExpMatch? match;

          if (value is List && (match = _regList.firstMatch(targetType)) != null) {
            targetType = match![1]!; // ignore: parameter_assignments
            return value
              .map<BaseType>((dynamic v) => deserialize<BaseType, BaseType>(v, targetType, growable: growable))
              .toList(growable: growable) as ReturnType;
          }
          if (value is Set && (match = _regSet.firstMatch(targetType)) != null) {
            targetType = match![1]!; // ignore: parameter_assignments
            return value
              .map<BaseType>((dynamic v) => deserialize<BaseType, BaseType>(v, targetType, growable: growable))
              .toSet() as ReturnType;
          }
          if (value is Map && (match = _regMap.firstMatch(targetType)) != null) {
            targetType = match![1]!.trim(); // ignore: parameter_assignments
            return Map<String, BaseType>.fromIterables(
              value.keys as Iterable<String>,
              value.values.map((dynamic v) => deserialize<BaseType, BaseType>(v, targetType, growable: growable)),
            ) as ReturnType;
          }
          break;
    }
    throw Exception('Cannot deserialize');
  }