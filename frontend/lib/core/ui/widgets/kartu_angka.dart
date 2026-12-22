import 'package:flutter/material.dart';
import 'package:smarthaul/app/theme/tokens.dart';
import 'package:smarthaul/core/ui/format.dart';

/// Nilai server dan tertunda terpisah (docs/26); angka tabular.
class KartuAngka extends StatelessWidget {
  const new({
    required this.label,
    required this.nilai,
    this.tertunda = 0,
    this.diperbarui,
    super.key,
  });

  final String label;
  final int nilai;
  final int tertunda;
  final DateTime? diperbarui;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Token.spasiHalaman),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: teks.bodyMedium),
            const SizedBox(height: Token.spasiSatuan),
            Text(
              Format.angka(nilai),
              style: teks.displaySmall?.copyWith(
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            if (tertunda > 0)
              Text(
                '+${Format.angka(tertunda)} belum terkirim',
                style: teks.labelMedium,
              ),
            if (diperbarui != null)
              Text(
                'Diperbarui ${Format.tanggal(diperbarui!)}',
                style: teks.labelSmall,
              ),
          ],
        ),
      ),
    );
  }
}
