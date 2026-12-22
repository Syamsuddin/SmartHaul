import 'package:flutter/material.dart';
import 'package:smarthaul/app/theme/tokens.dart';
import 'package:smarthaul/core/errors/error_text.dart';
import 'package:smarthaul/core/sync/status_sync.dart';
import 'package:smarthaul/core/ui/format.dart';

/// Di atas layar kerja petugas: n belum terkirim · n ditolak ·
/// kirim sekarang (docs/26).
class BannerSinkron extends StatelessWidget {
  const new({
    required this.status,
    required this.onKirimSekarang,
    super.key,
  });

  final StatusSync status;
  final VoidCallback onKirimSekarang;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;
    final bagian = <String>[
      if (status.antre > 0) '${Format.angka(status.antre)} belum terkirim',
      if (status.ditolak > 0) '${Format.angka(status.ditolak)} ditolak',
    ];
    if (status.sesiPerluDiperbarui) {
      bagian.add('sesi perlu diperbarui');
    }
    if (!status.dataLengkap) {
      bagian.add(ErrorText.dataBelumLengkap);
    }
    if (status.peringatanInternal) {
      bagian.add('gangguan server berulang; catatan tetap tersimpan');
    }
    if (bagian.isEmpty && !status.sedangKirim) return const SizedBox.shrink();
    return Material(
      color: status.ditolak > 0 || status.sesiPerluDiperbarui
          ? skema.errorContainer
          : skema.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Token.spasiHalaman,
          vertical: Token.spasiSatuan * 2,
        ),
        child: Row(
          children: [
            if (status.sedangKirim)
              const Padding(
                padding: EdgeInsets.only(right: Token.spasiSatuan * 2),
                child: SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            Expanded(
              child: Text(
                bagian.isEmpty ? 'Mengirim…' : bagian.join(' · '),
                style: teks.bodyMedium,
              ),
            ),
            if (status.antre > 0)
              TextButton(
                onPressed: status.sedangKirim ? null : onKirimSekarang,
                child: const Text('Kirim sekarang'),
              ),
          ],
        ),
      ),
    );
  }
}
