// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rekap_baris_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RekapBarisInner _$RekapBarisInnerFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'RekapBarisInner',
      json,
      ($checkedConvert) {
        final val = RekapBarisInner(
          kunci: $checkedConvert('kunci', (v) => v as String?),
          label: $checkedConvert('label', (v) => v as String?),
          relawanAktif: $checkedConvert(
            'relawan_aktif',
            (v) => (v as num?)?.toInt(),
          ),
          relawanCalon: $checkedConvert(
            'relawan_calon',
            (v) => (v as num?)?.toInt(),
          ),
          posko: $checkedConvert('posko', (v) => (v as num?)?.toInt()),
          subposko: $checkedConvert('subposko', (v) => (v as num?)?.toInt()),
          penugasanAktif: $checkedConvert(
            'penugasan_aktif',
            (v) => (v as num?)?.toInt(),
          ),
          checkin: $checkedConvert('checkin', (v) => (v as num?)?.toInt()),
          laporanSelesai: $checkedConvert(
            'laporan_selesai',
            (v) => (v as num?)?.toInt(),
          ),
          barangDiBawahAmbang: $checkedConvert(
            'barang_di_bawah_ambang',
            (v) => (v as num?)?.toInt(),
          ),
          porsiSalur: $checkedConvert(
            'porsi_salur',
            (v) => (v as num?)?.toInt(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'relawanAktif': 'relawan_aktif',
        'relawanCalon': 'relawan_calon',
        'penugasanAktif': 'penugasan_aktif',
        'laporanSelesai': 'laporan_selesai',
        'barangDiBawahAmbang': 'barang_di_bawah_ambang',
        'porsiSalur': 'porsi_salur',
      },
    );

Map<String, dynamic> _$RekapBarisInnerToJson(RekapBarisInner instance) =>
    <String, dynamic>{
      'kunci': ?instance.kunci,
      'label': ?instance.label,
      'relawan_aktif': ?instance.relawanAktif,
      'relawan_calon': ?instance.relawanCalon,
      'posko': ?instance.posko,
      'subposko': ?instance.subposko,
      'penugasan_aktif': ?instance.penugasanAktif,
      'checkin': ?instance.checkin,
      'laporan_selesai': ?instance.laporanSelesai,
      'barang_di_bawah_ambang': ?instance.barangDiBawahAmbang,
      'porsi_salur': ?instance.porsiSalur,
    };
