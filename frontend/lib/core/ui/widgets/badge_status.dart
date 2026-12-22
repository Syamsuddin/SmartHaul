import 'package:flutter/material.dart';
import 'package:smarthaul/app/theme/tokens.dart';

/// Status selalu disertai kata, bukan warna saja (docs/26).
/// Kuning/abu hanya sebagai latar dengan teks gelap (kontras AA).
class BadgeStatus extends StatelessWidget {
  const new({required this.label, required this.warna, super.key});

  /// Kondisi baik/lancar/tersedia.
  const new baik({required this.label, super.key})
      : warna = Token.lancar;

  /// Padat/perlu perhatian/hampir penuh.
  const new perhatian({required this.label, super.key})
      : warna = Token.perluPerhatian;

  /// Macet/rusak/penuh/darurat/ditolak.
  const new bahaya({required this.label, super.key})
      : warna = Token.darurat;

  /// Ditutup/nonaktif.
  const new nonaktif({required this.label, super.key})
      : warna = Token.nonaktif;

  final String label;
  final Color warna;

  bool get _teksTerang =>
      warna == Token.lancar ||
      warna == Token.darurat ||
      warna == Token.stikerBiru;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Token.spasiSatuan * 2,
        vertical: Token.spasiSatuan,
      ),
      decoration: BoxDecoration(
        color: warna,
        borderRadius: BorderRadius.circular(Token.radiusChip),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: _teksTerang ? Colors.white : skema.onSurface,
            ),
      ),
    );
  }
}
