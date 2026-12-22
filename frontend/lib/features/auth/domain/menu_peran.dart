import 'package:flutter/material.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

/// Menu per peran dari /me (docs/05). Aksi di luar hak tidak dirender.
/// Di web, pencatat offline tidak ditampilkan (docs/08).
class ItemMenu {
  const new({
    required this.label,
    required this.ikon,
    required this.rute,
    this.anak = const [],
  });

  factory modul(
    String label,
    IconData ikon, {
    List<String> anak = const [],
  }) {
    return ItemMenu(
      label: label,
      ikon: ikon,
      rute: '/modul/${slug(label)}',
      anak: [
        for (final a in anak)
          ItemMenu(label: a, ikon: Icons.chevron_right, rute: '/modul/${slug(a)}'),
      ],
    );
  }

  final String label;
  final IconData ikon;
  final String rute;
  final List<ItemMenu> anak;

  static String slug(String label) {
    return label
        .toLowerCase()
        .replaceAll('&', 'dan')
        .replaceAll(RegExp('[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-|-$'), '');
  }
}

const _statusSinkron = ItemMenu(
  label: 'Status sinkronisasi',
  ikon: Icons.sync,
  rute: '/status-sinkronisasi',
);

List<ItemMenu> menuUntuk(Pengguna p, {required bool web}) {
  switch (p.peran) {
    case Peran.admin:
      return [
        ItemMenu.modul('Dasbor komando', Icons.dashboard,
            anak: ['Ringkasan', 'Peta operasi']),
        ItemMenu.modul('Struktur lapangan', Icons.account_tree,
            anak: ['Zona koordinasi', 'Posko & subposko']),
        ItemMenu.modul('Relawan', Icons.groups,
            anak: ['Daftar', 'Shift & penugasan', 'Kartu identitas']),
        ItemMenu.modul('Logistik', Icons.inventory_2, anak: ['Stok', 'Mutasi']),
        ItemMenu.modul('Parkir', Icons.local_parking, anak: [
          'Kantong parkir',
          if (!web) 'Pencatat gerbang',
        ]),
        ItemMenu.modul('Dapur', Icons.restaurant,
            anak: ['Dapur umum', 'Produksi & penyaluran']),
        ItemMenu.modul('Lalu lintas', Icons.route, anak: [
          'Jaringan J & P',
          'Rute resmi',
          'Zona & stiker',
          'Rekap kendaraan',
        ]),
        ItemMenu.modul('Laporan', Icons.report,
            anak: ['Daftar', 'Kotak masuk WA']),
        ItemMenu.modul('Kesehatan', Icons.medical_services,
            anak: ['Posko', 'Kunjungan']),
        ItemMenu.modul('Penginapan', Icons.bed),
        ItemMenu.modul('Kebersihan', Icons.cleaning_services),
        ItemMenu.modul('Pengumuman', Icons.campaign),
        ItemMenu.modul('Rekap & laporan', Icons.summarize),
        ItemMenu.modul('Analitik AI', Icons.auto_awesome,
            anak: ['Ringkasan', 'Prediksi']),
        ItemMenu.modul('Pengaturan', Icons.settings, anak: [
          'Organisasi mitra',
          'Pengguna',
          'Master wilayah',
          'Periode haul & data historis',
        ]),
      ];
    case Peran.koordinator:
      final lingkup = p.organisasiId != null ? 'organisasi' : 'zona';
      return [
        ItemMenu.modul('Dasbor $lingkup', Icons.dashboard),
        ItemMenu.modul('Relawan', Icons.groups,
            anak: ['Daftar', 'Shift & penugasan']),
        ItemMenu.modul('Laporan', Icons.report,
            anak: ['Daftar', 'Kotak masuk WA']),
        ItemMenu.modul('Logistik $lingkup', Icons.inventory_2),
        ItemMenu.modul('Dapur $lingkup', Icons.restaurant),
        ItemMenu.modul('Pengumuman internal', Icons.campaign),
        ItemMenu.modul('Ringkasan AI', Icons.auto_awesome),
      ];
    case Peran.petugas:
      return [
        for (final m in p.modul ?? <Modul>[]) _menuModulPetugas(m, web: web),
        ItemMenu.modul('Buat laporan', Icons.edit_note),
        _statusSinkron,
      ];
    case Peran.relawan:
      return [
        ItemMenu.modul('Tugas saya', Icons.task_alt),
        ItemMenu.modul('Check-in QR', Icons.qr_code_scanner),
        ItemMenu.modul('Buat laporan', Icons.edit_note),
        ItemMenu.modul('Pengumuman', Icons.campaign),
        _statusSinkron,
      ];
  }
}

ItemMenu _menuModulPetugas(Modul m, {required bool web}) {
  switch (m) {
    case Modul.parkir:
      return ItemMenu.modul('Parkir', Icons.local_parking, anak: [
        'Kantong parkir',
        if (!web) 'Pencatat gerbang',
      ]);
    case Modul.dapur:
      return ItemMenu.modul('Dapur', Icons.restaurant,
          anak: ['Produksi & penyaluran']);
    case Modul.kesehatan:
      return ItemMenu.modul('Kesehatan', Icons.medical_services,
          anak: ['Catat kunjungan']);
    case Modul.logistik:
      return ItemMenu.modul('Logistik', Icons.inventory_2, anak: ['Mutasi']);
    case Modul.persimpangan:
      return ItemMenu.modul('Persimpangan', Icons.traffic,
          anak: ['Kondisi jalur']);
  }
}
