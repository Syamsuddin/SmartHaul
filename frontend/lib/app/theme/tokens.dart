import 'package:flutter/material.dart';

/// Satu-satunya rumah nilai rupa (docs/26). Dilarang nilai di luar tabel.
abstract final class Token {
  // Warna
  static const seed = Color(0xFF00695C);
  static const primaryTerang = Color(0xFF006A60);
  static const primaryGelap = Color(0xFF53DBC9);
  static const surfaceTerang = Color(0xFFF4FBF8);
  static const surfaceGelap = Color(0xFF0E1513);
  static const error = Color(0xFFBA1A1A);

  // Warna semantik kondisi
  static const lancar = Color(0xFF2E7D32);
  static const perluPerhatian = Color(0xFFF9A825);
  static const darurat = Color(0xFFC62828);
  static const nonaktif = Color(0xFF616161);

  // Warna stiker
  static const stikerBiru = Color(0xFF1565C0);
  static const stikerMerah = Color(0xFFC62828);
  static const stikerKuning = Color(0xFFF9A825);
  static const tanpaStiker = Color(0xFF9E9E9E);

  // Spasi (dp)
  static const spasiSatuan = 4.0;
  static const spasiHalaman = 16.0;
  static const jarakKartu = 12.0;

  // Radius
  static const radiusKartu = 12.0;
  static const radiusTombol = 20.0;
  static const radiusChip = 8.0;

  // Elevasi M3
  static const elevasiKartu = 1.0;
  static const elevasiDialog = 3.0;

  // Target sentuh
  static const sentuhMinimum = 48.0;
  static const gridLebar = 72.0;
  static const gridTinggi = 64.0;

  // Breakpoint M3
  static const compactMaks = 600.0;
  static const mediumMaks = 840.0;
  static const expandedMaks = 1200.0;
}
