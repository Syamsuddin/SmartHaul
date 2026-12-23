import 'package:flutter/material.dart';
import 'package:smarthaul/app/theme/tokens.dart';
import 'package:smarthaul/features/parkir/domain/pencatat.dart';
import 'package:smarthaul_api/smarthaul_api.dart';

/// Grid jenis × stiker terlihat (docs/26): tombol 72×64 dp, angka langkah
/// di tombol, Semantics per tombol, warna stiker dari token beku.
class GridPencatat extends StatelessWidget {
  const new({
    required this.stiker,
    required this.arah,
    required this.onKetuk,
    this.enabled = true,
    super.key,
  });

  final List<ZonaStiker> stiker;
  final MutasiParkirInputArahEnum arah;
  final void Function(JenisKendaraan jenis, ZonaStiker stiker) onKetuk;
  final bool enabled;

  static const List<(JenisKendaraan, String)> _jenis = [
    (JenisKendaraan.bus, 'Bus'),
    (JenisKendaraan.r4, 'R4'),
    (JenisKendaraan.r2, 'R2'),
  ];

  static Color warnaStiker(ZonaStikerWarnaEnum warna) {
    return switch (warna) {
      ZonaStikerWarnaEnum.biru => Token.stikerBiru,
      ZonaStikerWarnaEnum.merah => Token.stikerMerah,
      ZonaStikerWarnaEnum.kuning => Token.stikerKuning,
      // docs/26 hanya punya token biru/merah/kuning; sisanya netral
      // dengan label kata tetap tampil (warna bukan satu-satunya pembeda).
      ZonaStikerWarnaEnum.hijau ||
      ZonaStikerWarnaEnum.putih ||
      ZonaStikerWarnaEnum.lainnya =>
        Token.tanpaStiker,
    };
  }

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final masuk = arah == MutasiParkirInputArahEnum.masuk;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const SizedBox(width: 48),
            for (final s in stiker)
              SizedBox(
                width: Token.gridLebar + 4,
                child: Text(
                  s.nama,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: teks.labelMedium,
                ),
              ),
          ],
        ),
        const SizedBox(height: Token.spasiSatuan),
        for (final (jenis, label) in _jenis)
          Padding(
            padding: const EdgeInsets.only(bottom: Token.spasiSatuan),
            child: Row(
              children: [
                SizedBox(
                  width: 48,
                  child: Text(label, style: teks.titleMedium),
                ),
                for (final s in stiker)
                  Padding(
                    padding: const EdgeInsets.all(2),
                    child: Semantics(
                      label: '${masuk ? "Tambah" : "Kurangi"} '
                          '${langkahUntuk(jenis)} $label stiker ${s.nama}',
                      button: true,
                      excludeSemantics: true,
                      child: SizedBox(
                        width: Token.gridLebar,
                        height: Token.gridTinggi,
                        child: FilledButton(
                          onPressed: enabled ? () => onKetuk(jenis, s) : null,
                          style: FilledButton.styleFrom(
                            backgroundColor: warnaStiker(s.warna),
                            foregroundColor:
                                s.warna == ZonaStikerWarnaEnum.kuning
                                    ? Theme.of(context).colorScheme.onSurface
                                    : Colors.white,
                            padding: EdgeInsets.zero,
                          ),
                          child: Text(
                            '${masuk ? "+" : "−"}${langkahUntuk(jenis)}',
                            style: teks.titleMedium,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
